---
description: Faites en sorte que les agents se souviennent de ce qu'ils ont fait lors d'autres sessions et les jours précédents.
title: Conservez les souvenirs passées
---

Lorsqu'on "discute" avec des agents, il y a souvent des informations qui doivent être conservées entre les sessions
(par exemple les décisions prises et leurs raisons, l'état d'une tâche en cours, de petites particularités du projet
pas encore documentées quelque part).

C'est pourquoi divers outils existent pour stocker ce qui se passe, ce qui s'est passé pendant les sessions,
et résumer ces informations lorsque nécessaire.

{{< tabs >}}

{{< tab name="Mempalace" >}}
- **Upstream** : <https://github.com/MemPalace/mempalace>
- **Description** : des agents pour segmenter les souvenirs, des *hooks* pour stocker, un serveur MCP ou des *skills* pour récupérer
les informations de session dans une base **ChromaDB** locale.

**CLI** (nécessite `uv` ou `pipx`) :
```sh
mise use -g uv@latest
mise use -g 'pipx:mempalace@latest'
```

```sh
brew install uv
uv tool install mempalace
```

**Plugin** :
```sh
my-agent plugin marketplace add MemPalace/mempalace
my-agent plugin install mempalace@mempalace
```

```sh
apm marketplace add MemPalace/mempalace
apm install mempalace@mempalace
```
{{< /tab >}}

{{< tab name="Remember" >}}
- **Upstream** : <https://github.com/Digital-Process-Tools/claude-remember>
- **Description** : des *hooks* et un *skill* pour stocker et récupérer les informations de session dans des fichiers markdown.

```sh
my-agent plugin marketplace add Digital-Process-Tools/claude-marketplace
my-agent plugin install remember@dpt-plugins
```

```sh
apm marketplace add Digital-Process-Tools/claude-marketplace
apm install remember@dpt-plugins
```
{{< /tab >}}

{{< /tabs >}}
