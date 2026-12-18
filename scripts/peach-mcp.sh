#!/bin/sh
# starts the MCP server of the Peach CLI installed on this computer. the
# installer puts peach in ~/.local/bin, which an app started from the Dock
# may not have on its PATH.
if command -v peach >/dev/null 2>&1; then
  exec peach mcp
fi
exec "$HOME/.local/bin/peach" mcp
