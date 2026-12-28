# Open-Source EDA MCP Server Integration Guide (JPE-2.1)

This guide documents how to connect local AI coding/agent IDEs (Gemini CLI, Antigravity, Cursor, Claude Desktop) to open-source EDA tools via Model Context Protocol (MCP) servers for interactive RTL-to-GDSII control.

## Verified Open-Source EDA MCP Repositories
1. **OpenROAD-MCP** (`https://github.com/The-OpenROAD-Project/OpenROAD-MCP`): Official OpenROAD MCP server exposing floorplan, placement, CTS, routing, and OpenSTA timing inspection.
2. **mcp4eda** (`https://github.com/ssql2014/mcp4eda`): Unified MCP server wrapping Yosys, Icarus Verilog, Verilator, OpenLane/LibreLane, and GTKWave.
3. **klayout-draw-mcp** (`https://github.com/geniuskey/klayout-draw-mcp`): KLayout MCP bridge for GDSII inspection, DRC verification, and layout rendering.

## Example Local `mcp.json` Configuration
```json
{
  "mcpServers": {
    "openroad": {
      "command": "python3",
      "args": ["-m", "openroad_mcp.server"],
      "env": {
        "OPENROAD_BIN": "/usr/bin/openroad",
        "PDK_ROOT": "./pdk/ihp-sg13cmos5l"
      }
    },
    "mcp4eda": {
      "command": "npx",
      "args": ["-y", "mcp4eda"],
      "env": {
        "YOSYS_BIN": "/usr/bin/yosys",
        "IVERILOG_BIN": "/usr/bin/iverilog",
        "GTKWAVE_BIN": "/usr/bin/gtkwave"
      }
    },
    "klayout": {
      "command": "python3",
      "args": ["-m", "klayout_draw_mcp.server"],
      "env": {
        "KLAYOUT_BIN": "/usr/bin/klayout"
      }
    }
  }
}
```
