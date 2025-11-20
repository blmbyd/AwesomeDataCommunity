# Getting Started with SQLite + MCP Demo

👋 **Welcome!** This guide will help you get started with the SQLite + MCP demo in just a few minutes.

## What is This?

This demo lets you talk to a database using natural language in VSCode with GitHub Copilot. Instead of writing SQL queries from scratch, you can ask questions like:

> "@workspace Show me all cities with population over 10 million"

And Copilot will generate the SQL query for you! 🎉

## What You'll Need

Before starting, make sure you have:

- ✅ **VSCode** installed ([Download](https://code.visualstudio.com/))
- ✅ **GitHub Copilot** extension active in VSCode
- ✅ **Node.js** version 18 or higher ([Download](https://nodejs.org/))
- ✅ **Python 3.7+** (usually pre-installed on Mac/Linux)

### Quick Checks

```bash
# Check Python
python3 --version
# Should show: Python 3.x.x

# Check Node.js
node --version
# Should show: v18.x.x or higher
```

## Step 1: Create the Database (1 minute)

Open a terminal in this directory and run:

**Mac/Linux:**
```bash
./setup_mcp_demo.sh
```

**Windows (PowerShell):**
```powershell
.\setup_mcp_demo.ps1
```

**Or manually:**
```bash
python3 setup_sqlite_db.py
python3 test_database.py
```

You should see:
```
✅ Database setup complete!
```

This creates a file called `demo_data.db` with sample data about cities and companies.

## Step 2: Configure VSCode (2 minutes)

### Find Your Database Path

The test script shows you the path. It looks like:
- Mac: `/Users/yourname/Projects/AwesomeDataCommunity/demo_data.db`
- Windows: `C:/Users/yourname/Projects/AwesomeDataCommunity/demo_data.db`

**💡 Tip:** Copy this path! You'll need it in the next step.

### Update VSCode Settings

1. Open VSCode Settings:
   - Press `Ctrl+,` (Windows/Linux) or `Cmd+,` (Mac)
   - OR: Click ⚙️ icon → Settings

2. Search for: `copilot mcp`

3. Find and enable: **"GitHub > Copilot > Chat: MCP > Enabled"**

4. Click: **"Edit in settings.json"**

5. Add this configuration (paste your path where indicated):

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
          "YOUR_PATH_HERE/demo_data.db"
        ]
      }
    }
  }
}
```

6. **Replace** `YOUR_PATH_HERE` with your actual path:
   - Mac example: `/Users/yourname/Projects/AwesomeDataCommunity`
   - Windows example: `C:/Users/yourname/Projects/AwesomeDataCommunity`

7. Save the file (`Ctrl+S` or `Cmd+S`)

## Step 3: Restart VSCode (30 seconds)

**Important:** Close VSCode completely and reopen it.

- Don't just reload the window
- Fully quit and restart
- Open this project folder again

## Step 4: Test It! (1 minute)

1. Open GitHub Copilot Chat:
   - Press `Ctrl+I` (Windows/Linux) or `Cmd+I` (Mac)
   - OR: Click the chat icon in the sidebar

2. Type this question:
   ```
   @workspace What tables are in my database?
   ```

3. **Success! 🎉** If Copilot describes the `cities` and `companies` tables, you're all set!

## What to Try Next

### Easy Questions

Start with simple questions to get familiar:

```
@workspace How many cities are in the database?
```

```
@workspace Show me all the capital cities
```

```
@workspace Which company has the most employees?
```

### Intermediate Questions

Try asking for specific data:

```
@workspace Find all cities with population over 5 million
```

```
@workspace Show me tech companies founded before 2000
```

```
@workspace What's the average revenue of all companies?
```

### Advanced Questions

Ask for analysis and insights:

```
@workspace Calculate the total revenue by industry
```

```
@workspace Which cities have the most companies?
```

```
@workspace Show me companies with more than average employees
```

## Understanding the Responses

When you ask a question, Copilot will:

1. **Understand** what you're asking
2. **Check** the database schema
3. **Generate** the SQL query
4. **Explain** what it's doing

You can then:
- ✅ Copy the SQL to run yourself
- ✅ Ask for modifications
- ✅ Learn from the generated code

## Common Issues

### "Cannot find database"

**Problem:** The database path is wrong.

**Solution:**
1. Run `python3 test_database.py` again
2. Copy the exact path it shows
3. Update your settings.json
4. Restart VSCode

### "MCP server not connecting"

**Problem:** Node.js isn't installed or MCP isn't enabled.

**Solution:**
1. Check: `node --version`
2. If missing, install from [nodejs.org](https://nodejs.org/)
3. Make sure MCP is enabled in settings
4. Restart VSCode

### "No response from Copilot"

**Problem:** Copilot might not be using MCP context.

**Solution:**
1. Always start questions with `@workspace`
2. Make sure you're in the chat, not inline
3. Check that the database file exists
4. Look at VSCode Output panel → Select "MCP"

## Tips for Best Results

### Do's ✅

- **Be specific** in your questions
- **Start simple** and build complexity
- **Use @workspace** to ensure MCP context
- **Review queries** before running them
- **Ask for explanations** if confused

### Don'ts ❌

- **Don't skip @workspace** - it's important!
- **Don't assume perfection** - always review
- **Don't give up** - try rephrasing questions
- **Don't forget to save** VSCode settings

## Learning Resources

### Quick References

- **5-minute guide**: [MCP_QUICK_START.md](MCP_QUICK_START.md)
- **Example queries**: [example_queries.sql](example_queries.sql)
- **Full documentation**: [MCP_DEMO_SETUP.md](MCP_DEMO_SETUP.md)
- **Demo scenarios**: [MCP_DEMO_GUIDE.md](MCP_DEMO_GUIDE.md)

### Example Queries to Learn From

The `example_queries.sql` file has 30+ examples showing:
- Basic filtering and sorting
- Aggregations and statistics
- Joins between tables
- Advanced analytics
- Query optimization

Open it and try asking Copilot to explain what each query does!

## Practice Exercises

### Beginner Level

1. Find all companies in the "Technology" industry
2. List cities in descending order of population
3. Count how many capital cities there are
4. Show the top 5 companies by revenue

### Intermediate Level

1. Calculate the average population by country
2. Find companies with above-average revenue
3. List cities that have any companies (using JOIN)
4. Group companies by decade founded

### Advanced Level

1. Calculate revenue per employee for each company
2. Find cities with the highest company density
3. Compare capital vs non-capital city populations
4. Create a report of industries by total employees

## What You Learned

After completing this demo, you can:

- ✅ Set up MCP with SQLite
- ✅ Ask natural language questions about data
- ✅ Generate SQL queries with AI assistance
- ✅ Explore databases without memorizing syntax
- ✅ Learn SQL patterns from examples

## Next Steps

### Explore More

1. **Try all example queries** in `example_queries.sql`
2. **Read the demo guide** in `MCP_DEMO_GUIDE.md`
3. **Experiment** with your own questions
4. **Share** what you learned with others

### Apply to Your Projects

1. **Use your own data** - modify the CSV files
2. **Connect other databases** - PostgreSQL, MySQL
3. **Build applications** using MCP
4. **Teach others** - present this demo

### Get Help

If you're stuck:

1. Check the **troubleshooting** section in [MCP_QUICK_START.md](MCP_QUICK_START.md)
2. Review **common issues** above
3. Read the **detailed docs** in [MCP_DEMO_SETUP.md](MCP_DEMO_SETUP.md)
4. Look at the **summary** in [MCP_DEMO_SUMMARY.md](MCP_DEMO_SUMMARY.md)

## Feedback

We'd love to hear from you! Let us know:

- 👍 What worked well
- 🤔 What was confusing
- 💡 What you'd like to see added
- 🐛 Any bugs you found

---

## Quick Reference Card

| Task | Command |
|------|---------|
| Setup database | `python3 setup_sqlite_db.py` |
| Test database | `python3 test_database.py` |
| Open Copilot Chat | `Ctrl/Cmd + I` |
| Ask question | `@workspace <your question>` |
| View examples | Open `example_queries.sql` |
| Get help | Read `MCP_QUICK_START.md` |

---

**Ready to explore your data with AI! 🚀**

Having fun? Check out the other demos in this repository:
- Python examples with CSV files
- SQL optimization demonstrations
- GitHub Copilot best practices

Happy querying! 🎯
