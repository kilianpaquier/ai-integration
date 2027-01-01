---
description: Bloquez les commandes shell et git destructrices avant leur exécution.
title: DCG
---

- **Upstream**: <https://github.com/Dicklesworthstone/destructive_command_guard>
- **Plugin**:
  [https://gitlab.com/kilianpaquier/ai-integration](https://gitlab.com/kilianpaquier/ai-integration/-/tree/main/plugins/dcg)
- **Description**: Bloquez les commandes shell et git destructrices avant leur exécution.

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
