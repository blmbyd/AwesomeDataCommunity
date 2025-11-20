#!/bin/bash

# SQLite + MCP Demo Setup Script
# This script automates the setup process for the MCP demo

set -e

echo "=================================================="
echo "SQLite + MCP Demo Setup"
echo "=================================================="
echo ""

# Check Python
echo "Checking prerequisites..."
if ! command -v python3 &> /dev/null; then
    echo "❌ Python 3 is not installed"
    echo "   Please install Python 3.7 or higher"
    exit 1
fi
echo "✅ Python 3 found: $(python3 --version)"

# Check Node.js
if ! command -v node &> /dev/null; then
    echo "⚠️  Node.js is not installed"
    echo "   MCP requires Node.js 18+. Install from: https://nodejs.org/"
    echo ""
    read -p "Continue anyway? (y/n) " -n 1 -r
    echo
    if [[ ! $REPLY =~ ^[Yy]$ ]]; then
        exit 1
    fi
else
    echo "✅ Node.js found: $(node --version)"
fi

echo ""
echo "=================================================="
echo "Step 1: Creating SQLite Database"
echo "=================================================="
echo ""

# Create database
python3 setup_sqlite_db.py

echo ""
echo "=================================================="
echo "Step 2: Testing Database"
echo "=================================================="
echo ""

# Test database
python3 test_database.py

echo ""
echo "=================================================="
echo "Step 3: Next Steps"
echo "=================================================="
echo ""
echo "Your database is ready! Follow these steps:"
echo ""
echo "1. Open VSCode Settings (Ctrl/Cmd + ,)"
echo "2. Search for 'copilot mcp'"
echo "3. Enable 'GitHub > Copilot > Chat: MCP > Enabled'"
echo "4. Click 'Edit in settings.json'"
echo "5. Add the MCP configuration (see MCP_QUICK_START.md)"
echo ""
echo "For detailed instructions, see:"
echo "  • MCP_QUICK_START.md (5-minute guide)"
echo "  • MCP_DEMO_SETUP.md (full documentation)"
echo ""
echo "✅ Setup complete!"
echo "=================================================="
