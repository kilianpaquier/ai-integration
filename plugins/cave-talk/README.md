# cave-talk

Ultra-compressed communication mode. Cuts output tokens while keeping full technical accuracy.

Uses [**Caveman**](https://github.com/JuliusBrussee/caveman), with no affiliation or endorsement from its author.

<!-- BEGIN_AII_DOCS -->

## Hooks

| Event                                                | Script                        | Output                                               |
| ---------------------------------------------------- | ----------------------------- | ---------------------------------------------------- |
| `SessionStart`                                       | `scripts/caveman-activate.js` | the session level body, inlined into the script      |
| `UserPromptSubmit` (`PreInvocation` for Antigravity) | `scripts/caveman-mode.js`     | nothing, it saves the mode change the prompt carries |
| `UserPromptSubmit` (`PreInvocation` for Antigravity) | `scripts/caveman-activate.js` | a hint line naming the mode the session runs at      |

**Caveman** supports the following levels: `caveman`, `ultracave`, `megacave`, or `off` to disable.
Within a session, `/caveman <level>` switches the level and `stop caveman` (or `normal mode`) turns it off.

By default the level for all session is `caveman` (`manual` to start inactive), but it can be changed with the following order precedence:
- the `CAVEMAN_DEFAULT_MODE` environment variable
- a `.caveman/config.json` or `.caveman.json` within a repository with `defaultMode` property
- a `~/.config/caveman/config.json` (or under `$XDG_CONFIG_HOME/caveman/config.json`) with `defaultMode` property

## Skills

A subset of upstream skills is vendored as-is.
The `caveman`, `ultracave` and `megacave` skills need no manual invocation, the `SessionStart` hook already inlines the session level body.

| Skill             | Upstream                                                                             |
| ----------------- | ------------------------------------------------------------------------------------ |
| `caveman`         | <https://github.com/JuliusBrussee/caveman/blob/main/skills/caveman/SKILL.md>         |
| `caveman-commit`  | <https://github.com/JuliusBrussee/caveman/blob/main/skills/caveman-commit/SKILL.md>  |
| `caveman-explore` | <https://github.com/JuliusBrussee/caveman/blob/main/skills/caveman-explore/SKILL.md> |
| `megacave`        | <https://github.com/JuliusBrussee/caveman/blob/main/skills/megacave/SKILL.md>        |
| `ultracave`       | <https://github.com/JuliusBrussee/caveman/blob/main/skills/ultracave/SKILL.md>       |

## Installation

> [!warning]
> Nodejs is needed in `PATH` environment variable to work.
>
> On [**Codex**](https://learn.chatgpt.com/docs/hooks) 0.175.0 or later, approve the hooks with `/hooks` after each install or update.

**Native plugin (recommended)**:
```sh
my-agent plugin install cave-talk@one-for-all
```

**APM package**:
```sh
apm install kilianpaquier/ai-integration/plugins/cave-talk -g
```

**APM plugin**:
```sh
apm marketplace add kilianpaquier/ai-integration
apm install cave-talk@one-for-all -g
```

**Local clone**:
```sh
git clone https://gitlab.com/kilianpaquier/ai-integration
my-agent --plugin-dir ai-integration/plugins/cave-talk # load the plugin for a given session
apm install "$(pwd)/ai-integration/plugins/cave-talk" -g # install the plugin on a machine based on local changes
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
| **Devin**       | `.devin-plugin/plugin.json`       | `devin/hooks.json`                    |

> [!note]
> **APM** merges `.apm/hooks/hooks.json` into the target agent runtime settings (e.g. `~/.claude/settings.json`)
> and rewrites `${PLUGIN_ROOT}` to the path it deployed the scripts to.

## Limitations

On **Copilot**, the active mode is announced once at session start, not again on each prompt.
