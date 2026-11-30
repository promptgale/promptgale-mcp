#!/usr/bin/env sh
# Claude Code: add PromptGale (current project)
claude mcp add --transport http promptgale https://promptgale.com/mcp

# Or available in every project
# claude mcp add --transport http --scope user promptgale https://promptgale.com/mcp

# Then, inside Claude Code, run /mcp, pick promptgale, choose Authenticate and approve in the browser.
