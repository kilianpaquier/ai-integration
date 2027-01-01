---
title: Hook
---

Les *hooks* sont des configurations déterministes qui exécutent une commande, un *prompt*, un appel webhook, etc.
lorsqu'un événement se déclenche pendant l'exécution de la session.

Les événements se déclenchent à divers moments : au démarrage d'une session (`SessionStart`),
lorsqu'un utilisateur soumet une instruction (`UserPromptSubmit`),
avant l'exécution d'un outil (`PreToolUse`), et bien d'autres cas (la diversité dépend de l'agent *runtime* utilisé).

Les cas d'usage typiques des *hooks* incluent la limitation d'accès aux fichiers, la protection contre les commandes destructrices,
la télémétrie, le lint de code, ou même la sauvegarde et la restauration automatiques des souvenirs de session.

{{< tabs >}}

{{< tab name="Claude Code" >}}
- **Format** : [**Claude Code**](https://code.claude.com/docs/en/hooks#configuration)
- **Aussi lu par** : **Copilot** (niveau dépôt uniquement), **Devin**
- **Pour aller plus loin** :
  [events](https://code.claude.com/docs/en/hooks#hook-events),
  [matchers](https://code.claude.com/docs/en/hooks#matcher-patterns),
  [actions](https://code.claude.com/docs/en/hooks#hook-handler-fields)

```tree
repository/
└── .claude/
    ├── settings.json
    └── settings.local.json
~/.claude/
└── settings.json
~/.claude/plugins/cache/<marketplace>/<plugin>/<version>/
└── hooks/
    └── hooks.json
```

```json
{
    "hooks": {
        "PreToolUse": [
            {
                "matcher": "Bash",
                "hooks": [
                    {
                        "type": "command",
                        "command": "${CLAUDE_PROJECT_DIR}/.claude/hooks/lint-check.sh",
                        "args": []
                    }
                ]
            },
            {
                "matcher": "PowerShell",
                "hooks": [
                    {
                        "type": "command",
                        "command": "powershell.exe",
                        "args": ["-NoProfile", "-ExecutionPolicy", "Bypass", "-File", "${CLAUDE_PROJECT_DIR}/.claude/hooks/lint-check.ps1"]
                    }
                ]
            }
        ]
    }
}
```
{{< /tab >}}

{{< tab name="Codex" >}}
- **Format** : [**Codex**](https://learn.chatgpt.com/docs/hooks#config-shape)
- **Pour aller plus loin** :
  [events](https://learn.chatgpt.com/docs/hooks#sessionstart),
  [matchers](https://learn.chatgpt.com/docs/hooks#matcher-patterns),
  [actions](https://learn.chatgpt.com/docs/hooks#config-shape)

```tree
repository/
└── .codex/
    └── hooks.json
~/.codex/
└── hooks.json
~/.codex/plugins/cache/<marketplace>/<plugin>/<version>/
└── hooks/
    └── hooks.json
```

```json
{
    "hooks": {
        "PreToolUse": [
            {
                "matcher": "Bash",
                "hooks": [
                    {
                        "type": "command",
                        "command": ".codex/hooks/lint-check.sh",
                        "commandWindows": ".codex\\hooks\\lint-check.ps1"
                    }
                ]
            }
        ]
    }
}
```
{{< /tab >}}

{{< tab name="Copilot" >}}
- **Format** : [**Copilot**](https://docs.github.com/en/copilot/reference/hooks-reference#hook-configuration-format)
- **Pour aller plus loin** :
  [events](https://docs.github.com/en/copilot/reference/hooks-reference#hook-events),
  [matchers](https://docs.github.com/en/copilot/reference/hooks-reference#matcher-filtering),
  [actions](https://docs.github.com/en/copilot/reference/hooks-reference#hook-configuration-format)

```tree
repository/
└── .github/
    ├── copilot/
    │   ├── settings.json
    │   └── settings.local.json
    └── hooks/
        └── lint-check.json
~/.copilot/
├── hooks/
│   └── lint-check.json
└── settings.json
~/.copilot/installed-plugins/<marketplace>/<plugin>/
└── com.github.copilot/
    └── hooks/
        └── hooks.json
```

```json
{
    "version": 1,
    "hooks": {
        "preToolUse": [
            {
                "type": "command",
                "matcher": "bash",
                "bash": ".github/hooks/lint-check.sh",
                "powershell": ".github\\hooks\\lint-check.ps1"
            }
        ]
    }
}
```
{{< /tab >}}

{{< tab name="Mistral Vibe" >}}
- **Format** : [**Mistral Vibe**](https://docs.mistral.ai/vibe/code/cli/hooks)

```tree
repository/
└── .vibe/
    └── hooks.toml
~/.vibe/
└── hooks.toml
<plugin>/
└── ai.mistral.vibe/
    └── hooks.toml
```

```toml
[[hooks]]
name = "lint-check"
type = "pre_tool"
match = "bash"
command = "node .vibe/hooks/lint-check.js"
```
{{< /tab >}}

{{< tab name="Antigravity" >}}
- **Format** : [**Antigravity**](https://antigravity.google/docs/hooks?tab=cli)
- **Pour aller plus loin** :
  [events](https://antigravity.google/docs/hooks?tab=cli#lifecycle-events-at-a-glance),
  [matchers](https://antigravity.google/docs/hooks?tab=cli#tool-matchers)

```tree
repository/
└── .agents/
    └── hooks.json
~/.gemini/config/
└── hooks.json
~/.gemini/config/plugins/<plugin>/
└── hooks.json
```

```json
{
    "lint-check": {
        "PreToolUse": [
            {
                "matcher": "run_command",
                "hooks": [
                    {
                        "type": "command",
                        "command": "./scripts/lint-check.sh"
                    }
                ]
            }
        ]
    }
}
```
{{< /tab >}}

{{< tab name="Devin" >}}
- **Format** : [**Devin**](https://docs.devin.ai/cli/extensibility/hooks/overview)
- **Pour aller plus loin** :
  [events](https://docs.devin.ai/cli/extensibility/hooks/overview#hook-events)

```tree
repository/
└── .devin/
    ├── config.json
    ├── config.local.json
    └── hooks.v1.json
~/.config/devin/
└── config.json
~/path/to/locally/installed/plugins/<name>/
└── hooks.json
```

```json
{
    "PreToolUse": [
        {
            "matcher": "exec",
            "hooks": [
                {
                    "type": "command",
                    "command": "./scripts/lint-check.sh",
                    "timeout": 10
                }
            ]
        }
    ]
}
```
{{< /tab >}}

{{< tab name="Hermes Agent" >}}
- **Format** : [**Hermes Agent**](https://hermesagent.com/docs/user-guide/features/hooks)
- **Pour aller plus loin** :
  [events](https://hermesagent.com/docs/user-guide/features/hooks#plugin-hooks)

```tree
~/.hermes/
└── config.yaml
<plugin>/
├── __init__.py
└── plugin.yaml
```

```yaml
# config.yaml
hooks:
  pre_tool_call:
    - matcher: terminal
      command: ~/.hermes/agent-hooks/lint-check.sh
      timeout: 10
```

```python
# __init__.py
from hermes_sdk import HookContext, Plugin, tool

plugin = Plugin()

@plugin.on(tool.before_call)
def lint_check(ctx: HookContext, event):
    ... # renvoyer un `ToolBlock` pour bloquer l'appel, ou `None` pour le laisser passer
```
{{< /tab >}}

{{< tab name="OpenCode" >}}
- **Format** : [**OpenCode**](https://opencode.ai/docs/build/plugins/server#hooks)

```tree
repository/
└── .opencode/
    └── plugins/
        └── lint-check.ts
~/.config/opencode/
└── plugins/
    └── lint-check.ts
```

```ts
import { Plugin } from "@opencode/plugin"

export default Plugin.define({
  id: "lint-check",
  async setup(ctx) {
    await ctx.tool.hook("execute.before", (event) => {
      if (event.tool === "read") console.log(event.input)
    })
  },
})
```
{{< /tab >}}

{{< tab name="Pi" >}}
- **Format** : [**Pi**](https://github.com/earendil-works/pi/blob/main/packages/coding-agent/docs/extensions.md#events)

```tree
repository/
└── .pi/
    └── extensions/
        └── lint-check.ts
~/.pi/agent/
└── extensions/
    └── lint-check.ts
```

```ts
import { type ExtensionAPI, isToolCallEventType } from "@earendil-works/pi-coding-agent";

export default function (pi: ExtensionAPI) {
  pi.on("tool_call", async (event, ctx) => {
    if (isToolCallEventType("bash", event) && event.input.command.includes("rm -rf")) {
      const ok = await ctx.ui.confirm("Dangerous!", "Allow rm -rf?");
      if (!ok) return { block: true, reason: "Blocked by user" };
    }
  });
}
```
{{< /tab >}}

{{< /tabs >}}
