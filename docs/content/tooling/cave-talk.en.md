---
description: Cut verbose agent output (chat, docs, commits, code review) down to essentials.
title: Talk like cave humans
---

Agents tend to write a lot, from subagents spawning context and MCP requests/outputs to outputs shown to users, which increases token consumption.

The [**caveman**](https://github.com/JuliusBrussee/caveman) stack counters this by acting at different places within agent runtimes.

{{< tabs >}}

{{< tab name="Caveman" >}}
> [!note]
> The upstream installer sets up the hooks of several agent runtimes (e.g. **Claude Code**, **Codex**, **Copilot CLI**),
> whereas a [mirrored plugin](/interoperability/ai-integration/cave-talk) brings them the standard way, through the plugin system of each agent runtime.

- **Upstream**: <https://github.com/JuliusBrussee/caveman>
- **What is it**: A skill suite for compressed outputs, primarily for chat output, documentation, commits, code review,
and hooks to automatically activate **caveman** output mode.

```sh
claude plugin marketplace add kilianpaquier/ai-integration
claude plugin install cave-talk@one-for-all
```

```sh
apm marketplace add kilianpaquier/ai-integration
apm install cave-talk@one-for-all -g
```

```sh
apm install kilianpaquier/ai-integration/plugins/cave-talk -g
```

```sh
npx skills add kilianpaquier/ai-integration
```
{{< /tab >}}

{{< tab name="Caveman Code" >}}
> [!note]
> Since it's not a shareable component or pluggeable to mainstream agent runtimes,
> this documentation won't go into details about it.

- **Upstream**: <https://github.com/JuliusBrussee/caveman-code>
- **What is it**: A whole agent runtime to use instead of **Claude Code**, **Copilot**, etc.,
  including the whole **caveman** stack, and using subscriptionss to connect to LLMs.
{{< /tab >}}

{{< tab name="Caveman Shrink" >}}
> [!note]
> Since the integration can be complex in multi-MCP server environments, this documentation won't go into details about it.

- **Upstream**: <https://github.com/JuliusBrussee/caveman/tree/main/src/mcp-servers/caveman-shrink>
- **What is it**: An MCP proxy server to shorten the descriptions of the tools, prompts and resources that MCP servers list.
{{< /tab >}}

{{< /tabs >}}
