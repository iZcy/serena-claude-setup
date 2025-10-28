#!/bin/bash

################################################################################
# Universal Serena Setup Script for Claude Code
################################################################################
#
# This script sets up Serena (semantic code navigation tool) as an MCP server
# for Claude Code in any project directory. Serena can reduce Claude token usage
# by 30-60% through semantic code retrieval instead of full-file reading.
#
# USAGE:
#   1. Navigate to your project directory: cd /path/to/your/project
#   2. Run this script: bash setup-serena.sh
#   3. Restart your Claude Code session to load the MCP server
#
# REQUIREMENTS:
#   - uv (package manager): https://docs.astral.sh/uv/getting-started/installation/
#   - claude CLI tool (Claude Code)
#
# SUPPORTED LANGUAGES:
#   Python, TypeScript, JavaScript, PHP, Go, Rust, C/C++, Java, and 20+ more
#
# Author: Shareable setup script for token-efficient coding with Claude
# Source: https://github.com/oraios/serena
################################################################################

set -e  # Exit on error

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Helper functions
print_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

print_success() {
    echo -e "${GREEN}[SUCCESS]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

print_info() {
    echo -e "${BLUE}[INFO]${NC} $1"
}

print_header() {
    echo ""
    echo "═══════════════════════════════════════════════════════════"
    echo "  🚀 Serena Setup for Claude Code - Token Saver"
    echo "═══════════════════════════════════════════════════════════"
    echo ""
}

# Check if command exists
command_exists() {
    command -v "$1" >/dev/null 2>&1
}

# Main setup function
main() {
    print_header

    # Step 1: Check prerequisites
    print_info "Checking prerequisites..."

    if ! command_exists uv; then
        print_error "uv is not installed!"
        echo ""
        echo "Install uv first:"
        echo "  curl -LsSf https://astral.sh/uv/install.sh | sh"
        echo ""
        echo "Or visit: https://docs.astral.sh/uv/getting-started/installation/"
        exit 1
    fi
    print_success "uv is installed"

    if ! command_exists claude; then
        print_error "claude CLI is not installed!"
        echo ""
        echo "This script requires Claude Code CLI."
        echo "Visit: https://claude.com/code"
        exit 1
    fi
    print_success "claude CLI is installed"

    # Step 2: Detect current project
    PROJECT_DIR="$(pwd)"
    PROJECT_NAME="$(basename "$PROJECT_DIR")"

    print_info "Project directory: $PROJECT_DIR"
    print_info "Project name: $PROJECT_NAME"

    # Step 3: Validate project has code files
    print_info "Validating project..."

    CODE_FILES=$(find "$PROJECT_DIR" -maxdepth 3 -type f \( \
        -name "*.js" -o -name "*.ts" -o -name "*.tsx" -o -name "*.jsx" -o \
        -name "*.py" -o -name "*.php" -o -name "*.go" -o -name "*.rs" -o \
        -name "*.java" -o -name "*.c" -o -name "*.cpp" -o -name "*.h" \
    \) 2>/dev/null | wc -l)

    if [ "$CODE_FILES" -eq 0 ]; then
        print_warning "No common code files detected in the first 3 levels"
        read -p "Continue anyway? (y/N): " -n 1 -r
        echo
        if [[ ! $REPLY =~ ^[Yy]$ ]]; then
            print_info "Setup cancelled"
            exit 0
        fi
    else
        print_success "Found $CODE_FILES code files"
    fi

    # Step 4: Detect project type
    print_info "Detecting project type..."
    PROJECT_TYPE="Unknown"

    if [ -f "package.json" ]; then
        if grep -q "\"next\"" package.json 2>/dev/null; then
            PROJECT_TYPE="Next.js"
        elif grep -q "\"react\"" package.json 2>/dev/null; then
            PROJECT_TYPE="React"
        else
            PROJECT_TYPE="Node.js"
        fi
    elif [ -f "composer.json" ]; then
        if grep -q "laravel" composer.json 2>/dev/null; then
            PROJECT_TYPE="Laravel"
        else
            PROJECT_TYPE="PHP"
        fi
    elif [ -f "go.mod" ]; then
        PROJECT_TYPE="Go"
    elif [ -f "Cargo.toml" ]; then
        PROJECT_TYPE="Rust"
    elif [ -f "requirements.txt" ] || [ -f "pyproject.toml" ]; then
        PROJECT_TYPE="Python"
    fi

    print_success "Project type: $PROJECT_TYPE"

    # Step 5: Test Serena availability
    print_info "Testing Serena availability..."

    if ! uvx --from git+https://github.com/oraios/serena serena --version >/dev/null 2>&1; then
        print_warning "Could not verify Serena (this is okay, it will be installed on first use)"
    else
        print_success "Serena is accessible via uvx"
    fi

    # Step 6: Configure MCP server
    print_info "Configuring Serena as MCP server for Claude Code..."
    echo ""

    # Check if MCP server already exists
    if claude mcp list 2>/dev/null | grep -q "serena"; then
        print_warning "Serena MCP server already configured!"
        read -p "Remove existing configuration and reconfigure? (y/N): " -n 1 -r
        echo
        if [[ $REPLY =~ ^[Yy]$ ]]; then
            print_info "Removing existing Serena MCP configuration..."
            claude mcp remove serena 2>/dev/null || true
        else
            print_info "Keeping existing configuration"
            exit 0
        fi
    fi

    # Add MCP server
    MCP_COMMAND="claude mcp add serena -- uvx --from git+https://github.com/oraios/serena serena start-mcp-server --context ide-assistant --project \"$PROJECT_DIR\""

    print_info "Running: $MCP_COMMAND"
    echo ""

    if eval "$MCP_COMMAND"; then
        print_success "Serena MCP server configured successfully!"
    else
        print_error "Failed to configure Serena MCP server"
        echo ""
        echo "You can try manually with:"
        echo "$MCP_COMMAND"
        exit 1
    fi

    # Step 7: Success message
    echo ""
    echo "═══════════════════════════════════════════════════════════"
    print_success "Setup Complete!"
    echo "═══════════════════════════════════════════════════════════"
    echo ""
    echo "📋 Next Steps:"
    echo "  1. Restart your Claude Code session"
    echo "  2. Verify Serena tools are available:"
    echo "     - find_symbol"
    echo "     - find_referencing_symbols"
    echo "     - insert_after_symbol"
    echo ""
    echo "💡 Expected Benefits:"
    echo "  - 30-60% token reduction for symbol lookups"
    echo "  - Faster code navigation"
    echo "  - More efficient refactoring"
    echo ""
    echo "📖 Project Details:"
    echo "  - Name: $PROJECT_NAME"
    echo "  - Type: $PROJECT_TYPE"
    echo "  - Path: $PROJECT_DIR"
    echo ""
    echo "🔧 To remove Serena later:"
    echo "  claude mcp remove serena"
    echo ""
    echo "═══════════════════════════════════════════════════════════"
}

# Run main function
main
