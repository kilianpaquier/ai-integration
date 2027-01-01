#!/usr/bin/env node

// UserPromptSubmit hook: parses a mode change out of the prompt and saves it.

'use strict'

const fs = require('node:fs')
const os = require('node:os')
const path = require('node:path')

const { getDefaultMode, readSessionModeRaw, writeSessionMode } = require('./vendor/caveman-config')
const { parseModeChange } = require('./vendor/caveman-parse')

// stateDir is flexible to support multiple runtimes installation mode.
const stateDir = () => process.env.PLUGIN_DATA
    || process.env.CLAUDE_PLUGIN_DATA
    || process.env.COPILOT_PLUGIN_DATA
    || path.join(os.homedir(), '.agents')

// Antigravity names the session and the prompt its own way
const sessionOf = (payload) => payload.session_id || payload.conversationId
const promptOf = (payload) => payload.prompt || payload.lastUserInput || ''

const sessionMode = (sessionId, cwd) => {
    const mode = readSessionModeRaw(stateDir(), sessionId) || getDefaultMode(cwd)
    // manual is a startup policy only, caveman starts inactive until explicitly activated
    return mode === 'off' || mode === 'manual' ? null : mode
}

// Claude Code namespaces plugin skills with the plugin name (/cave-talk:ultracave),
// while the vendored parser only knows upstream's plugin namespace (/caveman:ultracave).
const upstreamNamespace = (prompt) => prompt.replace(/^(\s*)\/cave-talk:/i, '$1/caveman:')

const main = (payload) => {
    // Antigravity sends the same prompt before each model call, 0 being the first one
    if (payload.invocationNum) {
        return
    }

    const change = parseModeChange(upstreamNamespace(promptOf(payload)), { getDefaultMode: () => getDefaultMode(payload.cwd || process.env.DEVIN_PROJECT_DIR) })
    if (!change) {
        return
    }
    if (change.action === 'clear') {
        writeSessionMode(stateDir(), sessionOf(payload), null)
    }
    if (change.action === 'set') {
        writeSessionMode(stateDir(), sessionOf(payload), change.mode)
    }
}

if (require.main === module) {
    try {
        main(JSON.parse(fs.readFileSync(0, 'utf8').trim() || '{}')) // some events send no input body
        if (process.argv[2] === 'antigravity') {
            process.stdout.write('{}')
        }
    } catch (error) {
        process.stderr.write(`caveman-mode: ${error.message}`)
    }
} else {
    module.exports = { promptOf, sessionMode, sessionOf } // export for caveman-activate.js
}
