#!/usr/bin/env node

// UserPromptSubmit hook: parses a mode change out of the prompt and saves it.
// Writes nothing to stdout.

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

const sessionMode = (sessionId, cwd) => {
    const mode = readSessionModeRaw(stateDir(), sessionId) || getDefaultMode(cwd)
    // manual is a startup policy only, caveman starts inactive until explicitly activated
    return mode === 'off' || mode === 'manual' ? null : mode
}

// Runtime formats:
//  - most runtimes: session_id
//  - Cursor: conversation_id
const sessionOf = (data) => data.session_id || data.conversation_id

// Runtime formats:
//  - most runtimes: cwd
//  - Cursor: workspace_roots[0] (when cwd is absent)
const cwdOf = (data) => data.cwd || (data.workspace_roots || [])[0]

// Claude Code namespaces plugin skills with the plugin name (/cave-talk:ultracave),
// while the vendored parser only knows upstream's plugin namespace (/caveman:ultracave).
const upstreamNamespace = (prompt) => (prompt || '').replace(/^(\s*)\/cave-talk:/i, '$1/caveman:')

const main = (payload) => {
    const change = parseModeChange(upstreamNamespace(payload.prompt), { getDefaultMode: () => getDefaultMode(cwdOf(payload)) })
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
        main(JSON.parse(fs.readFileSync(0, 'utf8')))
    } catch {
        return
    }
} else {
    module.exports = { sessionMode } // export for caveman-activate.js
}
