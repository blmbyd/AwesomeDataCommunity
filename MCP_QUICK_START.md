# SQLite + MCP Quick Start (5 Minutes)

This is a simplified guide to get the SQLite + MCP demo running in your local VSCode as quickly as possible.

## Prerequisites

✅ **VSCode** installed  
✅ **GitHub Copilot** extension active  
✅ **Node.js** (v18+) - [Download here](https://nodejs.org/)  
✅ **Python 3.7+** - Usually pre-installed

## Step 1: Create the Database (1 minute)

Open a terminal in this directory and run:

```bash
python3 setup_sqlite_db.py
```

You should see:
```
✅ Database setup complete!
```

This creates `demo_data.db` with sample data.

## Step 2: Get the Database Path (30 seconds)

Get the full path to your database:

**Mac/Linux:**
```bash
pwd
# Output: /Users/yourname/Projects/AwesomeDataCommunity
# Full path: /Users/yourname/Projects/AwesomeDataCommunity/demo_data.db
```

**Windows (PowerShell):**
```powershell
pwd
# Output: C:\Users\yourname\Projects\AwesomeDataCommunity
# Full path: C:\Users\yourname\Projects\AwesomeDataCommunity\demo_data.db
```

## Step 3: Configure MCP in VSCode (2 minutes)

1. Open VSCode Settings: `Ctrl/Cmd + ,`
2. Search for: `copilot mcp`
3. Find: "**GitHub > Copilot > Chat: MCP > Enabled**" and **check it**
4. Click: "**Edit in settings.json**"
5. Add this configuration:

```json
{
  "github.copilot.chat.mcp.enabled": true,
  "github.copilot.chat.mcp.config": {
    "mcpServers": {
      "sqlite-demo": {
        "command": "npx",
        "args": [
          "-y",
          "@modelcontextprotocol/server-sqlite",
          "--db-path",
          "PASTE_YOUR_FULL_PATH_HERE/demo_data.db"
        ]
      }
    }
  }
}
```

**Important:** Replace `PASTE_YOUR_FULL_PATH_HERE` with the actual path from Step 2.

Example for Mac:
```json
"--db-path",
"/Users/yourname/Projects/AwesomeDataCommunity/demo_data.db"
```

Example for Windows (use forward slashes):
```json
"--db-path",
"C:/Users/yourname/Projects/AwesomeDataCommunity/demo_data.db"
```

6. Save the file (`Ctrl/Cmd + S`)

## Step 4: Restart VSCode (30 seconds)

1. Close VSCode completely
2. Reopen VSCode
3. Open this project folder

## Step 5: Test It! (1 minute)

1. Open GitHub Copilot Chat: `Ctrl/Cmd + I`
2. Type: `@workspace What tables are in my database?`

If it works, Copilot will describe the `cities` and `companies` tables! 🎉

## Try These Prompts

Once it's working, try:

```
@workspace Show me the top 5 cities by population
```

```
@workspace Write a query to find all companies with over 100,000 employees
```

```
@workspace What's the average revenue of companies in the Technology industry?
```

```
@workspace Create a query that shows which industries have the most companies
```

## Troubleshooting

### "Cannot find database"
- Check that the path is absolute (starts with `/` or `C:/`)
- Make sure you used forward slashes on Windows
- Verify the database file exists: `ls demo_data.db` (Mac/Linux) or `dir demo_data.db` (Windows)

### "MCP server not connecting"
- Verify Node.js is installed: `node --version`
- Restart VSCode completely
- Check VSCode Output panel → Select "MCP" from dropdown

### "Tables not found"
- Re-run: `python3 setup_sqlite_db.py`
- Check the database: `sqlite3 demo_data.db ".tables"`

## What's Next?

- 📖 Read [MCP_DEMO_SETUP.md](MCP_DEMO_SETUP.md) for detailed information
- 📝 Check [example_queries.sql](example_queries.sql) for sample queries
- 🎯 Try the demo scenarios in the full documentation

## Need Help?

1. Make sure all prerequisites are installed
2. Double-check the database path (most common issue!)
3. Restart VSCode after configuration changes
4. Check the detailed setup guide: [MCP_DEMO_SETUP.md](MCP_DEMO_SETUP.md)

---

**Ready to explore your data with AI! 🚀**
