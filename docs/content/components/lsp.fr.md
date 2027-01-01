---
title: LSP
---

Les **Language Server Protocol (LSP)** [existaient déjà](https://microsoft.github.io/language-server-protocol)
bien avant l'arrivée de l'IA.
C'est exactement ce qui est exécuté pour obtenir l'*IntelliSense* lors du développement dans IntelliJ, Zed, VSCode,
ou autre éditeur de code.

Lorsqu'un agent édite du code, il ne voit qu'un fichier et prédit comment il doit être écrit en se basant sur sa compréhension
du format (par exemple un `.java`, etc.), des fichiers du projet (car l'agent les a lus), et de la demande de l'utilisateur.

Pour contrer un potentiel code invalide et faciliter la navigation dans le code, les LSP peuvent être connectés aux agent *runtimes*,
et comme les [MCP](/components/mcp), ils offrent l'accès à des outils, par exemple pour vérifier que le code compile
ou trouver ce qui appelle une fonction.

Combiné à l'[indexation des projets](/tooling/code-indexing), un agent peut naviguer dans le code bien plus rapidement
et trouver ce dont il a besoin pour accomplir sa (ou ses) tâche(s).

{{< tabs >}}

{{< tab name="Claude Code" >}}
> [!note]
> Ce format ne peut être fourni que via des [plugins](/share/plugin).

- **Format** : [**Claude Code**](https://code.claude.com/docs/en/plugins-reference#lspservers)

```tree
~/.claude/plugins/cache/<marketplace>/<plugin>/<version>/
└── .lsp.json
```

```json
{
    "go": {
        "command": "gopls",
        "extensionToLanguage": { ".go": "go" },
        "startupTimeout": 120000
    }
}
```
{{< /tab >}}

{{< tab name="Copilot" >}}
- **Format** : [**Copilot**](https://docs.github.com/en/copilot/how-tos/copilot-cli/set-up-copilot-cli/add-lsp-servers#configuration-fields)

```tree
repository/
└── .github/
    └── lsp.json
~/.copilot/
└── lsp-config.json
~/.copilot/installed-plugins/<marketplace>/<plugin>/
└── com.github.copilot/
    └── lsp.json
```

```json
{
    "lspServers": {
      "go": {
          "command": "gopls",
          "fileExtensions": { ".go": "go" },
          "requestTimeoutMs": 90000
      }
    }
}
```
{{< /tab >}}

{{< tab name="Hermes Agent" >}}
- **Format** : [**Hermes Agent**](https://hermesagent.com/docs/user-guide/features/lsp)

```tree
~/.hermes/
└── config.yaml
```

```yaml
lsp:
  enabled: true # désactivé par défaut
  servers: # uniquement pour les serveurs que Hermes Agent n'inclut pas déjà
    my-language:
      command: ["my-language-server", "--stdio"]
      extensions: [".mylang"]
```
{{< /tab >}}

{{< /tabs >}}
