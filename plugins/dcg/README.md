# dcg

Block destructive shell and git commands before they run.

<!-- BEGIN_AII_DOCS -->

## Hooks

| Event        | Output                                                                                                                  |
| ------------ | ----------------------------------------------------------------------------------------------------------------------- |
| `PreToolUse` | blocks the command when [`dcg`](https://github.com/Dicklesworthstone/destructive_command_guard) flags it as destructive |

> [!warning]
> `dcg` must already be installed and available in `PATH`.
> This plugin only wires the hook, it does not install or manage the `dcg` binary.
>
> On [**Codex**](https://learn.chatgpt.com/docs/hooks) 0.175.0 or later, the plugin blocks nothing until you approve its hook with `/hooks` after each install or update.

## Installation

**Native plugin (recommended)**:
```sh
my-agent plugin install dcg@one-for-all
```

**APM package**:
```sh
apm install kilianpaquier/ai-integration/plugins/dcg -g
```

**APM plugin**:
```sh
apm marketplace add kilianpaquier/ai-integration
apm install dcg@one-for-all -g
```

**Local clone**:
```sh
git clone https://gitlab.com/kilianpaquier/ai-integration
my-agent --plugin-dir ai-integration/plugins/dcg # load the plugin for a given session
apm install "$(pwd)/ai-integration/plugins/dcg" -g # install the plugin on a machine based on local changes
```

<!-- END_AII_DOCS -->

## Compatibility table

| Agent Runtime   | Manifest                          | Hook configuration                    |
| --------------- | --------------------------------- | ------------------------------------- |
| **APM**         | `apm.yml`                         | `.apm/hooks/hooks.json`               |
| **Antigravity** | `.antigravity-plugin/plugin.json` | `hooks.json`                          |
| **Claude Code** | `.claude-plugin/plugin.json`      | `claude/hooks.json`                   |
| **Codex**       | `plugin.json`                     | `com.openai/hooks.json`               |
| **Copilot**     | `plugin.json`                     | `com.github.copilot/hooks/hooks.json` |

> [!note]
> **APM** merges `.apm/hooks/hooks.json` into the target agent runtime settings (e.g. `~/.claude/settings.json`)
> and rewrites `${PLUGIN_ROOT}` to the path it deployed the scripts to.
