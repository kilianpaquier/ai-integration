---
title: Instruction / Règle
---

Les instructions sont les règles globales qu'un agent doit respecter lorsqu'il agit,
qu'il s'agisse de pratiques à appliquer, de la façon de développer, de conventions de nommage, etc.

Mais ce n'est pas que ça : pour éviter de saturer le contexte avec toutes les instructions spécifiques
aux langages ou types de fichiers (markdown, java, go, etc.), des fichiers d'instructions spécifiques peuvent être créés.

En procédant ainsi, l'agent *runtime* ne charge dans son contexte que le contenu du frontmatter au début d'une session,
et ne charge les instructions spécifiques que lorsqu'il travaille avec les fichiers concernés.

Pour éviter de dupliquer des instructions entre agent *runtimes* ou fichiers, des références `@filepath` peuvent être utilisées
dans les instructions pour charger des fichiers spécifiques (par exemple `@README.md`, `@AGENTS.md`).

{{< tabs >}}

{{< tab name="AGENTS.md" >}}
> [!important]
> Standard neutre de l'[Agentic AI Foundation](https://aaif.io/).

- **Format** : [**AGENTS.md**](https://agents.md/)
- **Lu par** : **Codex**, **Copilot**, **Claude Code**, **Mistral Vibe**, **Devin**, **Antigravity**, **OpenCode**, **Pi**, **Hermes Agent**

```tree
repository/
└── AGENTS.md
```
{{< /tab >}}

{{< tab name="Claude Code" >}}
- **Format** : [**Claude Code**](https://code.claude.com/docs/en/memory#path-specific-rules)
- **Aussi lu par** : **Copilot**

```tree
repository/
├── .claude/
│   └── rules/
│       └── code-style.md
├── AGENTS.md
└── CLAUDE.md
~/.claude/
├── rules/
│   └── code-style.md
└── CLAUDE.md
```

Par défaut, **Claude Code** ne lit `AGENTS.md` que si le projet n'a ni `CLAUDE.md`, ni `.claude/CLAUDE.md`, ni `CLAUDE.local.md`.

```yaml
---
paths: ["src/api/**/*.ts"]
---

List of rules to respect for TypeScript API files
```
{{< /tab >}}

{{< tab name="Codex" >}}
- **Format** : [**Codex**](https://learn.chatgpt.com/docs/agent-configuration/agents-md#how-codex-discovers-guidance)

```tree
repository/
├── src/
│   └── api/
│       └── AGENTS.md
├── AGENTS.md
└── AGENTS.override.md
~/.codex/
├── AGENTS.md
└── AGENTS.override.md
```
{{< /tab >}}

{{< tab name="Copilot" >}}
- **Format** : [**Copilot**](https://docs.github.com/en/copilot/how-tos/copilot-cli/customize-copilot/add-custom-instructions#creating-path-specific-custom-instructions)

```tree
repository/
├── .github/
│   ├── instructions/
│   │   └── ruby-models.instructions.md
│   └── copilot-instructions.md
├── AGENTS.md
├── CLAUDE.md
└── GEMINI.md
~/.copilot/
├── instructions/
│   └── ruby-models.instructions.md
└── copilot-instructions.md
```

```yaml
---
applyTo: "app/models/**/*.rb"
excludeAgent: code-review
---

Handle Ruby model files matching this pattern with the project's ActiveRecord conventions.
```
{{< /tab >}}

{{< tab name="Mistral Vibe" >}}
- **Format** : [**Mistral Vibe**](https://docs.mistral.ai/vibe/code/cli/agents#agents-md-support)

```tree
repository/
├── src/
│   └── api/
│       └── AGENTS.md
└── AGENTS.md
~/.vibe/
└── AGENTS.md
```
{{< /tab >}}

{{< tab name="Antigravity" >}}
- **Format** : [**Antigravity**](https://antigravity.google/docs/rules)

```tree
repository/
├── .agents/
│   ├── rules/
│   │   └── code-style.md
│   ├── AGENTS.md
│   └── GEMINI.md
├── AGENTS.md
└── GEMINI.md
~/.gemini/
├── config/
│   ├── rules/
│   │   └── code-style.md
│   ├── AGENTS.md
│   └── GEMINI.md
├── AGENTS.md
└── GEMINI.md
~/.gemini/config/plugins/<plugin>/
└── rules/
    └── code-style.md
```

```yaml
---
trigger: glob # "always_on", "model_decision", "glob" ou "manual"
globs: "src/api/**/*.ts"
---

List of rules to respect for TypeScript API files
```
{{< /tab >}}

{{< tab name="Devin" >}}
- **Format** : [**Devin**](https://docs.devin.ai/cli/extensibility/rules)

```tree
repository/
├── .devin/
│   ├── rules/
│   │   └── code-style.md
│   └── global_rules.md
├── AGENTS.local.md
├── AGENTS.md
└── CLAUDE.md
~/.config/devin/
└── AGENTS.md
~/.devin/
├── rules/
│   └── code-style.md
└── global_rules.md
```

```yaml
---
description: Rules for TypeScript API files
trigger: model_decision # "always_on", "model_decision", "glob", "agent" ou "manual"
---

List of rules to respect for TypeScript API files
```
{{< /tab >}}

{{< tab name="Hermes Agent" >}}
- **Format** : [**Hermes Agent**](https://hermesagent.com/docs/user-guide/features/context-files)

```tree
repository/
├── src/
│   └── api/
│       └── AGENTS.md
├── .hermes.md
├── AGENTS.md
├── AGENTS.override.md
├── CLAUDE.md
└── HERMES.md
~/.hermes/
└── SOUL.md
```

Priorité : `.hermes.md` ou `HERMES.md` > `AGENTS.override.md` > `AGENTS.md` > `CLAUDE.md`.
{{< /tab >}}

{{< tab name="OpenCode" >}}
- **Format** : [**OpenCode**](https://opencode.ai/docs/instructions)

```tree
repository/
├── src/
│   └── api/
│       └── AGENTS.md
└── AGENTS.md
~/.config/opencode/
└── AGENTS.md
```

Dans un répertoire sans `AGENTS.md`, **OpenCode** lit `CLAUDE.md`, et sans `AGENTS.md` global, il lit `~/.claude/CLAUDE.md`.
{{< /tab >}}

{{< tab name="Pi" >}}
- **Format** : [**Pi**](https://github.com/earendil-works/pi/blob/main/packages/coding-agent/docs/configuration.md#context-files)

```tree
repository/
├── .pi/
│   ├── APPEND_SYSTEM.md
│   └── SYSTEM.md
├── AGENTS.md
├── AGENTS.override.md
└── CLAUDE.md
~/.pi/agent/
├── AGENTS.md
├── AGENTS.override.md
├── APPEND_SYSTEM.md
└── SYSTEM.md
```
{{< /tab >}}

{{< /tabs >}}
