# Serena Setup for Claude Code - Universal Script

This script sets up [Serena](https://github.com/oraios/serena) as an MCP server for Claude Code in any project directory. Serena enables semantic code navigation that can **reduce Claude token usage by 30-60%** through intelligent symbol-level retrieval instead of full-file reading.

## Quick Start

### 1. Install Prerequisites

**Install `uv` (required):**
```bash
curl -LsSf https://astral.sh/uv/install.sh | sh
```

**Install Claude Code** (if not already installed):
- Visit: https://claude.com/code

### 2. Run Setup

Navigate to your project and run the script:

```bash
cd /path/to/your/project
bash setup-serena.sh
```

### 3. Restart Claude Code

After setup completes, restart your Claude Code session to load the MCP server.

## What Does This Do?

The script will:

1. ✅ Check that `uv` and `claude` CLI are installed
2. 📁 Detect your current project directory and name
3. 🔍 Validate your project has code files
4. 🏷️ Identify project type (Laravel, React, Next.js, etc.)
5. ⚙️ Configure Serena as an MCP server for Claude Code
6. 🎉 Provide next steps and verification instructions

## Supported Languages & Frameworks

Serena works with **20+ programming languages** including:

- **JavaScript/TypeScript** - React, Next.js, Node.js, Vue, Angular
- **PHP** - Laravel, Symfony, WordPress
- **Python** - Django, Flask, FastAPI
- **Go** - Any Go projects
- **Rust** - Any Rust projects
- **Java** - Spring Boot, etc. (note: slower startup on Linux)
- **C/C++** - Any C/C++ projects

## How Serena Saves Tokens

### Traditional Approach (High Token Usage):
```
User: "Find the processPayment function"
Claude: Reads entire file (2000 tokens)
```

### With Serena (Low Token Usage):
```
User: "Find the processPayment function"
Claude: Uses find_symbol tool → Returns only that function (150 tokens)
```

### Token Savings Breakdown:

| Task Type | Traditional | With Serena | Savings |
|-----------|------------|-------------|---------|
| Symbol lookup | 500-2000 tokens | 50-200 tokens | 80-90% |
| Find references | 1000-5000 tokens | 100-500 tokens | 80-90% |
| Targeted refactoring | 2000-10000 tokens | 500-2000 tokens | 70-80% |
| Complex feature work | 10000+ tokens | 5000-8000 tokens | 20-50% |

**Overall expected savings: 30-60%** depending on task type.

## New Tools Available in Claude Code

After setup, Claude will have access to these semantic tools:

- **`find_symbol`** - Locate functions, classes, variables by name
- **`find_referencing_symbols`** - Find all references to a symbol
- **`insert_after_symbol`** - Edit code at specific symbol locations
- And more LSP-powered capabilities

## Multi-Project Usage

### Per-Project Setup (Recommended)

Run the script in each project you want to optimize:

```bash
cd ~/project1 && bash setup-serena.sh
cd ~/project2 && bash setup-serena.sh
cd ~/project3 && bash setup-serena.sh
```

Each project gets its own MCP server configuration.

### Switching Between Projects

When you work in a project with Serena configured, the semantic tools will automatically be available. You can work on multiple projects - just make sure you're in the correct directory when starting Claude Code.

## Troubleshooting

### "uv is not installed"

Install uv first:
```bash
curl -LsSf https://astral.sh/uv/install.sh | sh
source ~/.bashrc  # or ~/.zshrc
```

### "claude CLI is not installed"

This script requires Claude Code CLI. Get it from https://claude.com/code

### "Serena MCP server already configured"

The script will ask if you want to reconfigure. Choose:
- **Yes (y)** - Remove old config and reconfigure for current project
- **No (n)** - Keep existing configuration

### "No common code files detected"

The script couldn't find typical code files (`.js`, `.py`, `.php`, etc.) in the first 3 directory levels. This might mean:
- You're in the wrong directory
- It's a specialized project type not auto-detected
- The code is deeper in subdirectories

You can still continue if you're sure this is a code project.

### Script Fails During MCP Configuration

Try running the command manually:

```bash
claude mcp add serena -- uvx --from git+https://github.com/oraios/serena \
  serena start-mcp-server --context ide-assistant --project "$(pwd)"
```

### Serena Tools Not Appearing in Claude Code

1. Make sure you **restarted** your Claude Code session
2. Verify MCP server is configured:
   ```bash
   claude mcp list
   ```
   You should see `serena` in the list
3. Check MCP server logs if available
4. Try removing and reconfiguring:
   ```bash
   claude mcp remove serena
   bash setup-serena.sh
   ```

## Sharing with Friends

This script is designed to be shareable! Your friends can:

1. **Copy the script file:**
   ```bash
   # Share setup-serena.sh via GitHub, email, USB, etc.
   ```

2. **Use it in their projects:**
   ```bash
   cd /their/project
   bash setup-serena.sh
   ```

3. **Start saving tokens immediately** after restart

No project-specific configuration needed - it's universal!

## Removing Serena

If you want to remove Serena from a project:

```bash
claude mcp remove serena
```

This won't affect other projects where Serena is configured.

## Performance Considerations

### Resource Usage

- Serena runs language servers in the background
- Each language server uses ~50-200MB RAM
- CPU usage is minimal during idle
- First symbol lookup may take 1-2 seconds (LSP startup)

### Language-Specific Notes

- **Java**: Slower startup time (~5-10 seconds), may have issues on macOS/Linux
- **TypeScript**: Fast and stable
- **Python**: Fast and stable
- **PHP**: Fast and stable (includes Laravel support)
- **Go/Rust**: Fast and stable

### When Not to Use Serena

- **Very small projects** (<100 files) - Token savings minimal
- **Non-code projects** - Documentation-only repos won't benefit
- **First-time exploration** - Broad understanding still needs file reading

## Advanced Configuration

### Custom Configuration File

Serena stores global configuration at:
```
~/.serena/serena_config.yml
```

Edit with:
```bash
uvx --from git+https://github.com/oraios/serena serena config edit
```

### Per-Project Configuration

Each project can have custom settings in:
```
/your/project/.serena/project.yml
```

This is created automatically on first use.

### Multiple Projects Simultaneously

You can configure Serena for multiple projects. The MCP server will use whichever project you're currently working in.

## Learn More

- **Serena GitHub**: https://github.com/oraios/serena
- **Claude Code Docs**: https://claude.com/code/docs
- **MCP Protocol**: https://modelcontextprotocol.io/

## Token Savings Calculator

Estimate your savings:

**Your typical Claude Code session:**
- Symbol lookups per session: _____ × 1500 tokens = _____ tokens
- File explorations per session: _____ × 1000 tokens = _____ tokens
- **Total tokens per session:** _____ tokens

**With Serena (assuming 50% savings):**
- **New total:** _____ tokens (50% of above)
- **Tokens saved:** _____ tokens per session

**Monthly savings (assuming 20 sessions/month):**
- **Tokens saved:** _____ tokens × 20 = _____ tokens/month

## Contributing

Found an issue or improvement? Submit an issue or PR to the Serena repository:
https://github.com/oraios/serena/issues

## License

This setup script is provided as-is for educational and productivity purposes. Serena is licensed under its own terms (see Serena repository).

---

**Happy Token Saving! 🚀**

Made with ❤️ for the Claude Code community
