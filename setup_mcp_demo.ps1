# SQLite + MCP Demo Setup Script for Windows
# This script automates the setup process for the MCP demo

Write-Host "==================================================" -ForegroundColor Cyan
Write-Host "SQLite + MCP Demo Setup" -ForegroundColor Cyan
Write-Host "==================================================" -ForegroundColor Cyan
Write-Host ""

# Check Python
Write-Host "Checking prerequisites..." -ForegroundColor Yellow
try {
    $pythonVersion = python --version 2>&1
    Write-Host "✅ Python found: $pythonVersion" -ForegroundColor Green
} catch {
    Write-Host "❌ Python is not installed" -ForegroundColor Red
    Write-Host "   Please install Python 3.7 or higher from https://www.python.org/" -ForegroundColor Red
    exit 1
}

# Check Node.js
try {
    $nodeVersion = node --version 2>&1
    Write-Host "✅ Node.js found: $nodeVersion" -ForegroundColor Green
} catch {
    Write-Host "⚠️  Node.js is not installed" -ForegroundColor Yellow
    Write-Host "   MCP requires Node.js 18+. Install from: https://nodejs.org/" -ForegroundColor Yellow
    Write-Host ""
    $continue = Read-Host "Continue anyway? (y/n)"
    if ($continue -ne "y") {
        exit 1
    }
}

Write-Host ""
Write-Host "==================================================" -ForegroundColor Cyan
Write-Host "Step 1: Creating SQLite Database" -ForegroundColor Cyan
Write-Host "==================================================" -ForegroundColor Cyan
Write-Host ""

# Create database
python setup_sqlite_db.py
if ($LASTEXITCODE -ne 0) {
    Write-Host "❌ Database creation failed" -ForegroundColor Red
    exit 1
}

Write-Host ""
Write-Host "==================================================" -ForegroundColor Cyan
Write-Host "Step 2: Testing Database" -ForegroundColor Cyan
Write-Host "==================================================" -ForegroundColor Cyan
Write-Host ""

# Test database
python test_database.py
if ($LASTEXITCODE -ne 0) {
    Write-Host "❌ Database test failed" -ForegroundColor Red
    exit 1
}

Write-Host ""
Write-Host "==================================================" -ForegroundColor Cyan
Write-Host "Step 3: Next Steps" -ForegroundColor Cyan
Write-Host "==================================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "Your database is ready! Follow these steps:" -ForegroundColor Green
Write-Host ""
Write-Host "1. Open VSCode Settings (Ctrl + ,)"
Write-Host "2. Search for 'copilot mcp'"
Write-Host "3. Enable 'GitHub > Copilot > Chat: MCP > Enabled'"
Write-Host "4. Click 'Edit in settings.json'"
Write-Host "5. Add the MCP configuration (see MCP_QUICK_START.md)"
Write-Host ""
Write-Host "For detailed instructions, see:"
Write-Host "  • MCP_QUICK_START.md (5-minute guide)"
Write-Host "  • MCP_DEMO_SETUP.md (full documentation)"
Write-Host ""
Write-Host "✅ Setup complete!" -ForegroundColor Green
Write-Host "==================================================" -ForegroundColor Cyan
