# Serena Setup for Claude Code 🚀

**Save 30-60% Claude tokens** with semantic code navigation powered by [Serena](https://github.com/oraios/serena).

This universal setup script configures Serena as an MCP server for Claude Code in **any project** with a single command. Works with 20+ programming languages including JavaScript/TypeScript, PHP, Python, Go, Rust, and more.

## Quick Start

### One-Time Setup

Clone this repository once:

```bash
git clone https://github.com/YOUR_USERNAME/serena-claude-setup.git ~/serena-setup
```

### Use in Any Project

Navigate to your project and run:

```bash
cd /path/to/your/project
bash ~/serena-setup/setup-serena.sh
```

Restart your Claude Code session, and you're done! 🎉

## What This Does

The script will:

1. ✅ Check prerequisites (`uv` and Claude CLI)
2. 📁 Auto-detect your project type (Laravel, React, Next.js, etc.)
3. 🔍 Validate your project has code files
4. ⚙️ Configure Serena as an MCP server for Claude Code
5. 🎯 Provide verification steps and next actions

## Prerequisites

### 1. Install `uv` (Required)

```bash
curl -LsSf https://astral.sh/uv/install.sh | sh
source ~/.bashrc  # or ~/.zshrc
```

### 2. Install Claude Code

Get it from: https://claude.com/code

## How Serena Saves Tokens

### Traditional Approach:
```
User: "Find the processPayment function"
Claude: Reads entire 2000-line file → 2000 tokens
```

### With Serena:
```
User: "Find the processPayment function"
Claude: Uses find_symbol → Returns only that function → 150 tokens
```

**Result: 92% token savings on symbol lookups!**

### Expected Savings by Task Type

| Task Type | Traditional | With Serena | Savings |
|-----------|------------|-------------|---------|
| Symbol lookup | 500-2000 tokens | 50-200 tokens | 80-90% |
| Find references | 1000-5000 tokens | 100-500 tokens | 80-90% |
| Targeted refactoring | 2000-10000 tokens | 500-2000 tokens | 70-80% |
| Complex features | 10000+ tokens | 5000-8000 tokens | 20-50% |

**Overall: 30-60% token reduction** across typical coding sessions.

## Supported Languages & Frameworks

- **JavaScript/TypeScript** - React, Next.js, Vue, Angular, Node.js
- **PHP** - Laravel, Symfony, WordPress
- **Python** - Django, Flask, FastAPI
- **Go** - Any Go projects
- **Rust** - Any Rust projects
- **Java** - Spring Boot, etc.
- **C/C++** - Any C/C++ projects
- Plus 15+ more languages!

## Advanced: One-Liner Install

For quick setup without cloning:

```bash
bash <(curl -fsSL https://raw.githubusercontent.com/YOUR_USERNAME/serena-claude-setup/main/setup-serena.sh)
```

**Note:** We recommend cloning for transparency and offline use.

## Multi-Project Usage

You can use this script across **unlimited projects**:

```bash
# Setup for project 1
cd ~/projects/web-app
bash ~/serena-setup/setup-serena.sh

# Setup for project 2
cd ~/projects/api-server
bash ~/serena-setup/setup-serena.sh

# Setup for project 3
cd ~/projects/mobile-app
bash ~/serena-setup/setup-serena.sh
```

Each project gets its own optimized MCP configuration.

## Updating the Script

Pull the latest version anytime:

```bash
cd ~/serena-setup
git pull
```

Then run in your projects again to reconfigure with the latest updates.

## New Claude Tools Available

After setup, Claude Code gains these semantic tools:

- **`find_symbol`** - Locate functions, classes, variables by name
- **`find_referencing_symbols`** - Find all references to a symbol
- **`insert_after_symbol`** - Edit code at specific symbol locations
- Plus more LSP-powered capabilities!

## Troubleshooting

### "uv is not installed"

Install uv first:
```bash
curl -LsSf https://astral.sh/uv/install.sh | sh
source ~/.bashrc  # or ~/.zshrc
```

### "claude CLI is not installed"

Get Claude Code from: https://claude.com/code

### "Serena MCP server already configured"

The script will ask if you want to reconfigure. Choose:
- **Yes** - Reconfigure for current project
- **No** - Keep existing configuration

### Tools not appearing after restart?

1. Verify MCP server is configured:
   ```bash
   claude mcp list
   ```
2. Ensure you **restarted** Claude Code session
3. Try reconfiguring:
   ```bash
   claude mcp remove serena
   bash ~/serena-setup/setup-serena.sh
   ```

## Removing Serena

To remove from a project:

```bash
claude mcp remove serena
```

## Documentation

For detailed documentation, troubleshooting, and advanced configuration, see:
- **[DETAILED_GUIDE.md](./DETAILED_GUIDE.md)** - Full documentation

## Sharing with Friends

Share this repository with your developer friends! They can:

1. Clone once: `git clone https://github.com/YOUR_USERNAME/serena-claude-setup.git ~/serena-setup`
2. Use in any project: `bash ~/serena-setup/setup-serena.sh`
3. Save tokens immediately!

## Contributing

Found a bug or have a suggestion? Open an issue or submit a PR!

## Resources

- **Serena**: https://github.com/oraios/serena
- **Claude Code**: https://claude.com/code
- **MCP Protocol**: https://modelcontextprotocol.io/

## License

MIT License - See [LICENSE](./LICENSE) file for details.

---

**Made with ❤️ for the Claude Code community**

Start saving tokens today! 🎯
