---
title: Agent (personnalisé)
---

Les sessions gérant des revues, investigations, *builds* ou autres tâches variées, toutes au sein de la même conversation,
peuvent vite saturer le contexte principal.

C'est là que les agents personnalisés (ou sous-agents) entrent en jeu : chacun dédié à un type de tâche,
avec son propre modèle, ses propres accès aux outils et son propre *prompt* système.

Ils délèguent des tâches ou exécutent du travail en parallèle pendant une session sans saturer le contexte principal,
sans avoir à démarrer une nouvelle session avec un agent préconfiguré.

{{< tabs >}}

{{< tab name="Claude Code" >}}
- **Format** : [**Claude Code**](https://code.claude.com/docs/en/sub-agents#supported-frontmatter-fields)
- **Aussi lu par** : **Copilot** (niveau dépôt uniquement)

```tree
repository/
└── .claude/
    └── agents/
        └── agent-name.md
~/.claude/
└── agents/
    └── agent-name.md
~/.claude/plugins/cache/<marketplace>/<plugin>/<version>/
└── agents/
    └── agent-name.md
```

```yaml
---
name: agent-name
description: What this agent specializes in and when it should be invoked
model: opus # "opus", "sonnet", "haiku", "fable", "inherit" ou un ID de modèle précis
tools: Glob, Grep, Read
# many other frontmatter properties
---

Detailed system prompt for the agent describing its role, expertise and behavior.
```
{{< /tab >}}

{{< tab name="Codex" >}}
- **Format** : [**Codex**](https://learn.chatgpt.com/docs/agent-configuration/subagents?surface=app#app-custom-agent-file-schema)

```tree
repository/
└── .codex/
    └── agents/
        └── reviewer.toml
~/.codex/
└── agents/
    └── reviewer.toml
```

```toml
name = "reviewer"
description = "PR reviewer focused on correctness, security, and missing tests."
developer_instructions = """
Review code like an owner. Prioritize correctness, security, and test coverage.
"""
```
{{< /tab >}}

{{< tab name="Copilot" >}}
- **Format** : [**Copilot**](https://docs.github.com/en/copilot/reference/custom-agents-configuration#yaml-frontmatter-properties)

```tree
repository/
└── .github/
    └── agents/
        └── agent-name.agent.md
~/.copilot/
└── agents/
    └── agent-name.agent.md
~/.copilot/installed-plugins/<marketplace>/<plugin>/
└── com.github.copilot/
    └── agents/
        └── agent-name.agent.md
```

```yaml
---
name: agent-name
description: What this agent specializes in and when it should be invoked
model: claude-opus-5.5
models: [claude-opus-5.5, gpt-6.2-sol] # Copilot CLI uniquement, le premier disponible est utilisé à la place de "model"
tools: read, search # accepte aussi les valeurs de Claude Code
# many other frontmatter properties
---

Detailed system prompt for the agent describing its role, expertise and behavior.
```
{{< /tab >}}

{{< tab name="Mistral Vibe" >}}
- **Format** : [**Mistral Vibe**](https://docs.mistral.ai/vibe/code/cli/agents#custom-agents)

```tree
repository/
└── .vibe/
    ├── agents/
    │   └── developer.toml
    └── prompts/
        └── developer.md
~/.vibe/
├── agents/
│   └── reviewer.toml
└── prompts/
    └── reviewer.md
<plugin>/
└── ai.mistral.vibe/
    └── agents/
        └── reviewer.toml
```

```toml
agent_type = "subagent" # "agent" (user-selectable) or "subagent" (delegation-only)
display_name = "Reviewer"
description = "Read-only subagent for code review."
system_prompt_id = "reviewer" # must point to a valid prompts/<id>.md
```
{{< /tab >}}

{{< tab name="Antigravity" >}}
- **Format** : [**Antigravity**](https://antigravity.google/docs/subagents/)

```tree
repository/
└── .agents/
    └── agents/
        ├── developer/
        │   └── agent.md
        └── reviewer.md
~/.gemini/config/
└── agents/
    ├── developer/
    │   └── agent.md
    └── reviewer.md
~/.gemini/config/plugins/<plugin>/
└── agents/
    └── reviewer.md
```

```yaml
---
name: reviewer
description: What this agent specializes in and when it should be invoked
subagent: true
mainAgent: false
model: pro # "inherit", "flash", or "pro"
commandExecutionPolicy: sandbox # "off", "auto", "eager", or "sandbox"
---

Detailed system prompt for the agent describing its role, expertise and behavior.
```
{{< /tab >}}

{{< tab name="Devin" >}}
- **Format** : [**Devin**](https://docs.devin.ai/cli/subagents)

```tree
repository/
├── .agents/
│   └── agents/
│       └── reviewer.md
└── .devin/
    └── agents/
        ├── developer/
        │   └── AGENT.md
        └── reviewer.md
~/.config/devin/
└── agents/
    ├── developer/
    │   └── AGENT.md
    └── reviewer.md
~/path/to/locally/installed/plugins/<name>/
└── agents/
    └── reviewer.md
```

```yaml
---
name: reviewer
description: What this agent specializes in and when it should be invoked
model: sonnet
allowed-tools: [glob, grep, read]
---

Detailed system prompt for the agent describing its role, expertise and behavior.
```
{{< /tab >}}

{{< tab name="OpenCode" >}}
- **Format** : [**OpenCode**](https://opencode.ai/docs/agents)

```tree
repository/
└── .opencode/
    └── agents/
        └── reviewer.md
~/.config/opencode/
└── agents/
    └── reviewer.md
```

```yaml
---
description: What this agent specializes in and when it should be invoked
mode: subagent # "primary", "subagent" ou "all"
model: anthropic/claude-sonnet-5-5 # "provider/model" avec un "#variant" optionnel
---

Detailed system prompt for the agent describing its role, expertise and behavior.
```
{{< /tab >}}

{{< tab name="Pi" >}}
> [!note]
> **Pi** ne fournit pas de sous-agents, ils viennent donc de son [extension d'exemple `subagent`](https://github.com/earendil-works/pi/tree/main/packages/coding-agent/examples/extensions/subagent).
> Cette extension ne charge les agents du projet que sur activation explicite.

- **Format** : [**Pi**](https://github.com/earendil-works/pi/tree/main/packages/coding-agent/examples/extensions/subagent)

```tree
repository/
└── .pi/
    └── agents/
        └── reviewer.md
~/.pi/agent/
└── agents/
    └── reviewer.md
```

```yaml
---
name: reviewer
description: What this agent specializes in and when it should be invoked
tools: read, grep, find, ls
model: claude-haiku-4-5
---

Detailed system prompt for the agent describing its role, expertise and behavior.
```
{{< /tab >}}

{{< /tabs >}}
