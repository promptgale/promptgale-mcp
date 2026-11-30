# Install PromptGale (for AI agents such as Cline)

PromptGale is a hosted (remote) MCP server. There is nothing to clone, build or run locally.

1. Add a remote MCP server named `promptgale`:
   - URL: `https://promptgale.com/mcp`
   - Transport: Streamable HTTP
   - Authentication: OAuth 2.1, discovered automatically from the server. No API key needed.

   Cline (MCP servers settings, `cline_mcp_settings.json`):

   ```json
   {
     "mcpServers": {
       "promptgale": {
         "type": "streamableHttp",
         "url": "https://promptgale.com/mcp"
       }
     }
   }
   ```

2. Start the sign-in (in Cline, click Authenticate on the promptgale server). The user's browser opens a PromptGale page where they log in and click Approve. Wait until the server shows as connected.
3. Check it works: call the `whoami` tool and report which account is connected and its available credits. Then call `get_capabilities` and summarize the engines, countries and prices it returns.

Notes:

- Some answers take longer than a minute. If the client stops tool calls early, raise its MCP tool timeout to 300 s, or pass `waitSeconds` and poll `get_task`.
- If the client cannot do OAuth for MCP, ask the user for an API key (created at https://promptgale.com/dashboard/keys) and send it as the header `X-API-Key: pk_live_...` (`Authorization: Bearer pk_live_...` works too). Never write the key into a file that is shared or committed.
- New accounts have no credits: the user starts the trial or a plan at https://promptgale.com/pricing before tasks can run.
- Setup for every client: https://promptgale.com/connect.txt
