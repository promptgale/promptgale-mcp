# Directory manifests

Drafts of the files some MCP directories ask for, kept here so they stay in sync with the server.

- `docker/promptgale/`: entry for [docker/mcp-registry](https://github.com/docker/mcp-registry) (remote server, OAuth). It is copied into `servers/promptgale/` of a fork of that repo when the PR is copied into `servers/promptgale/` of a fork of that repo when the PR is opened.

Files at the repo root used by directories:

- `server.json`: same metadata as the Official MCP Registry entry `com.promptgale/mcp`.
- `.mcp.json`: MCP server config detected by cursor.directory.
- `lhm.plugin.json`: owner manifest for the LobeHub MCP marketplace.
- `glama.json`: maintainers for Glama.
- `llms-install.md`: setup steps for agents such as Cline.
