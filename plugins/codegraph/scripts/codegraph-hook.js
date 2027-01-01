#!/usr/bin/env node

'use strict'

const { execFileSync } = require('node:child_process')
const fs = require('node:fs')
const path = require('node:path')

const message = 'Use codegraph-mcp skill for code discovery. MCP unavailable? Fall back to the codegraph-cli skill.'

const codegraph = (cwd, args) => {
    // Windows installs codegraph as a .cmd file, which only cmd.exe can start
    const [file, ...prefix] = process.platform === 'win32' ? [process.env.ComSpec, '/d', '/c', 'codegraph'] : ['codegraph']
    try {
        return execFileSync(file, [...prefix, ...args], {
            cwd,
            encoding: 'utf8',
            env: { ...process.env, NoDefaultCurrentDirectoryInExePath: '1' }, // keeps cmd.exe from running a codegraph.cmd found in cwd
            timeout: 4000,
            stdio: ['ignore', 'pipe', 'ignore'],
        }).trim()
    } catch {
        return null
    }
}

const statusContext = (cwd, event) => {
    const stdout = codegraph(cwd, ['status', '-j'])
    const status = stdout ? JSON.parse(stdout) : null
    if (!status) {
        return null
    }

    if (!status.initialized) {
        const action = event === 'SubagentStart'
            ? 'ask parent agent to run `codegraph init`'
            : 'run `codegraph init` to build one'
        return `No codegraph index, ${action}. ${message}`
    }

    const pending = status.pendingChanges || {}
    const changed = (pending.added || 0) + (pending.modified || 0) + (pending.removed || 0)
    const stale = changed > 0 ? ` ${changed} file(s) changed, run 'codegraph sync'.` : ''
    return `codegraph indexed ${status.fileCount} files, ${status.nodeCount} symbols.${stale} ${message}`
}

// output returns only the fields the agent reads, since some agents (Codex) reject a hook printing unknown ones
const output = (agent, event, context) => {
    switch (agent) {
        case 'antigravity':
            return { injectSteps: [{ systemMessage: { systemMessage: context } }] }
        // APM installs the same command for every agent, one body covers them all but Codex, whose copy sits under .codex
        case 'apm':
            if (__dirname.split(path.sep).includes('.codex')) {
                return output('codex', event, context)
            }
            return {
                additionalContext: context,
                context,
                hookSpecificOutput: { hookEventName: event, additionalContext: context },
            }
        case 'claude':
        case 'codex':
        case 'devin':
            return { hookSpecificOutput: { hookEventName: event, additionalContext: context } }
        case 'copilot':
            return { additionalContext: context }
        default:
            throw new Error(`unknown agent '${agent}'`)
    }
}

const main = (payload) => {
    const [agent, event] = process.argv.slice(2) // comes from hooks calls
    const cwd = typeof payload.cwd === 'string' ? payload.cwd : process.env.DEVIN_PROJECT_DIR || process.cwd()

    const context = statusContext(cwd, event)
    if (context === null) {
        if (agent === 'antigravity') {
            process.stdout.write('{}') // Antigravity expects a JSON object from every hook
        }
        return // no status (codegraph missing or failing), a null additionalContext fails Claude Code's hook validation
    }
    process.stdout.write(JSON.stringify(output(agent, event, context)))
}

try {
    main(JSON.parse(fs.readFileSync(0, 'utf8').trim() || '{}')) // some events send no input body
} catch (error) {
    process.stderr.write(`codegraph-hook: ${error.message}`)
}
