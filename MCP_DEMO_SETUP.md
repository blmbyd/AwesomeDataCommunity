# SQLite + MCP Demo Setup Guide

## Overview

This demo showcases how to use the Model Context Protocol (MCP) with SQLite to enable GitHub Copilot to interact with your database directly in VSCode. This allows Copilot to understand your database schema, suggest queries, and help with data analysis tasks.

## What is MCP?

Model Context Protocol (MCP) is an open protocol that enables AI assistants like GitHub Copilot to securely connect to data sources and tools. With MCP, Copilot can:
- Read your database schema
- Execute queries (with your permission)
- Provide context-aware suggestions based on actual data
- Help write and optimize SQL queries

## Prerequisites

- **VSCode** with GitHub Copilot extension installed
- **Node.js** (v18 or higher) - Required for the MCP SQLite server
- **Python 3.7+** - For setting up the database
- **GitHub Copilot Chat** extension enabled

## Quick Start (5 Minutes)

### Step 1: Set Up the Database

Run the setup script to create and populate the SQLite database:

```bash
python3 setup_sqlite_db.py
```

This will:
- Create `demo_data.db` with two tables: `cities` and `companies`
- Populate the database with sample data from CSV files
- Create indexes for optimized queries
- Display database statistics

Expected output:
```
Setting up SQLite database for MCP demo...
Created database: demo_data.db
Created tables: cities, companies
Created indexes for optimized queries
Loaded 20 cities from cities_worldwide.csv
Loaded 20 companies from tech_companies.csv
✅ Database setup complete!
```

### Step 2: Configure MCP in VSCode

1. Open VSCode Settings (Ctrl/Cmd + ,)
2. Search for "Copilot: MCP"
3. Click "Edit in settings.json"
4. Add the MCP configuration:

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
          "FULL_PATH_TO/demo_data.db"
        ]
      }
    }
  }
}
```

**Important:** Replace `FULL_PATH_TO` with the absolute path to your `demo_data.db` file.

Example:
- **Windows:** `C:/Users/YourName/Projects/AwesomeDataCommunity/demo_data.db`
- **Mac/Linux:** `/Users/YourName/Projects/AwesomeDataCommunity/demo_data.db`

### Step 3: Restart VSCode

After updating the settings:
1. Close VSCode completely
2. Reopen VSCode
3. Open the folder containing `demo_data.db`

### Step 4: Verify MCP Connection

1. Open GitHub Copilot Chat (Ctrl/Cmd + I)
2. Type: `@workspace What tables are in the database?`
3. Copilot should recognize the SQLite database through MCP and describe the schema

## Alternative Setup: Using Configuration File

Instead of editing settings.json directly, you can use the provided `mcp_config.json` file:

1. Copy the MCP configuration template:
```bash
cp mcp_config.json ~/.config/Code/User/globalStorage/github.copilot-chat/mcp.json
```

2. Edit the file to update the database path:
```bash
# Mac/Linux
nano ~/.config/Code/User/globalStorage/github.copilot-chat/mcp.json

# Windows (PowerShell)
notepad $env:APPDATA\Code\User\globalStorage\github.copilot-chat\mcp.json
```

3. Update the `--db-path` argument with the full path to your `demo_data.db`

## Demo Scenarios

Once MCP is configured, try these interactions with GitHub Copilot Chat:

### 1. Database Schema Exploration

**Prompt:**
```
@workspace Show me the structure of the cities table
```

**Expected Response:**
Copilot will describe the columns, types, and relationships.

### 2. Query Generation

**Prompt:**
```
@workspace Write a query to find all capital cities with population over 5 million
```

**Expected Response:**
```sql
SELECT city_name, country, population 
FROM cities 
WHERE is_capital = 1 AND population > 5000000
ORDER BY population DESC;
```

### 3. Data Analysis

**Prompt:**
```
@workspace Which industry has the most companies in our database?
```

Copilot will analyze the companies table and provide insights.

### 4. Complex Queries

**Prompt:**
```
@workspace Find the top 5 cities by total revenue of companies headquartered there
```

**Expected Response:**
```sql
SELECT 
    c.city_name,
    c.country,
    COUNT(co.company_name) as num_companies,
    SUM(co.revenue_billions) as total_revenue
FROM cities c
JOIN companies co ON c.city_name = co.headquarters_city
GROUP BY c.city_name, c.country
ORDER BY total_revenue DESC
LIMIT 5;
```

### 5. Query Optimization

**Prompt:**
```
@workspace This query is slow, how can I optimize it?
SELECT * FROM companies WHERE headquarters_city LIKE '%San%';
```

Copilot will suggest index improvements and query rewrites.

### 6. Data Insertion

**Prompt:**
```
@workspace Help me insert a new city into the database
```

Copilot will suggest an INSERT statement with proper syntax.

## Example Workflows

### Workflow 1: Data Exploration
1. Open Copilot Chat
2. Ask: `@workspace What data do we have about tech companies?`
3. Follow up: `@workspace Show me companies founded before 2000`
4. Analyze: `@workspace What's the average revenue by industry?`

### Workflow 2: Report Generation
1. Ask: `@workspace Create a summary of cities by continent`
2. Request: `@workspace Calculate statistics for each country`
3. Export: `@workspace Generate a CSV export query for this data`

### Workflow 3: Query Debugging
1. Paste a slow query in chat
2. Ask: `@workspace Why is this query slow?`
3. Request: `@workspace Show me an optimized version`
4. Compare: `@workspace Explain the performance difference`

## Troubleshooting

### MCP Server Not Connecting

**Symptoms:** Copilot doesn't recognize the database

**Solutions:**
1. Check that Node.js is installed: `node --version`
2. Verify the database path is absolute (not relative)
3. Ensure the database file exists and is readable
4. Restart VSCode completely
5. Check VSCode Output panel for MCP logs

### Permission Errors

**Symptoms:** "Cannot access database" errors

**Solutions:**
1. Check file permissions: `ls -la demo_data.db`
2. Ensure the database isn't locked by another process
3. Try running setup script again

### Wrong Database Path

**Symptoms:** MCP connects but shows no tables

**Solutions:**
1. Use absolute path, not relative
2. On Windows, use forward slashes: `C:/Users/...`
3. Avoid spaces in path (or use proper escaping)

### Node Package Issues

**Symptoms:** MCP server fails to start

**Solutions:**
```bash
# Clear npm cache
npm cache clean --force

# Install server manually
npm install -g @modelcontextprotocol/server-sqlite

# Update configuration to use global install
"command": "mcp-server-sqlite"
```

## Advanced Configuration

### Read-Only Mode

For safety, you can configure the MCP server in read-only mode:

```json
{
  "command": "npx",
  "args": [
    "-y",
    "@modelcontextprotocol/server-sqlite",
    "--db-path",
    "FULL_PATH_TO/demo_data.db",
    "--readonly"
  ]
}
```

### Multiple Databases

You can connect to multiple databases:

```json
{
  "mcpServers": {
    "sqlite-demo": {
      "command": "npx",
      "args": ["-y", "@modelcontextprotocol/server-sqlite", "--db-path", "demo_data.db"]
    },
    "sqlite-production": {
      "command": "npx",
      "args": ["-y", "@modelcontextprotocol/server-sqlite", "--db-path", "prod_data.db", "--readonly"]
    }
  }
}
```

### Custom Server Options

```json
{
  "command": "npx",
  "args": [
    "-y",
    "@modelcontextprotocol/server-sqlite",
    "--db-path",
    "demo_data.db"
  ],
  "env": {
    "DEBUG": "mcp:*"
  }
}
```

## Database Schema Reference

### Cities Table

| Column | Type | Description |
|--------|------|-------------|
| id | INTEGER | Primary key |
| city_name | TEXT | Name of the city |
| country | TEXT | Country name |
| latitude | REAL | Latitude coordinate |
| longitude | REAL | Longitude coordinate |
| population | INTEGER | Population count |
| timezone | TEXT | Timezone identifier |
| elevation_m | REAL | Elevation in meters |
| founded_year | INTEGER | Year founded |
| is_capital | BOOLEAN | Capital city flag |

### Companies Table

| Column | Type | Description |
|--------|------|-------------|
| id | INTEGER | Primary key |
| company_name | TEXT | Company name |
| headquarters_city | TEXT | HQ city |
| latitude | REAL | HQ latitude |
| longitude | REAL | HQ longitude |
| employees | INTEGER | Number of employees |
| revenue_billions | REAL | Revenue in billions USD |
| industry | TEXT | Industry category |
| is_public | BOOLEAN | Public company flag |
| founded_year | INTEGER | Year founded |

## Sample Queries

### Basic Queries

```sql
-- All cities in USA
SELECT * FROM cities WHERE country = 'USA';

-- Top 10 companies by employees
SELECT company_name, employees 
FROM companies 
ORDER BY employees DESC 
LIMIT 10;

-- Capital cities
SELECT city_name, country, population 
FROM cities 
WHERE is_capital = 1;
```

### Join Queries

```sql
-- Companies with their city details
SELECT 
    co.company_name,
    co.industry,
    c.city_name,
    c.country,
    c.population
FROM companies co
JOIN cities c ON co.headquarters_city = c.city_name;

-- Cities with company count
SELECT 
    c.city_name,
    c.country,
    COUNT(co.company_name) as num_companies,
    SUM(co.revenue_billions) as total_revenue
FROM cities c
LEFT JOIN companies co ON c.city_name = co.headquarters_city
GROUP BY c.city_name, c.country;
```

### Analytical Queries

```sql
-- Revenue per capita by city
SELECT 
    c.city_name,
    c.population,
    SUM(co.revenue_billions) as total_revenue,
    ROUND(SUM(co.revenue_billions) * 1000000000 / c.population, 2) as revenue_per_capita
FROM cities c
JOIN companies co ON c.city_name = co.headquarters_city
GROUP BY c.city_name, c.population
ORDER BY revenue_per_capita DESC;

-- Industry distribution
SELECT 
    industry,
    COUNT(*) as company_count,
    SUM(employees) as total_employees,
    SUM(revenue_billions) as total_revenue,
    AVG(revenue_billions) as avg_revenue
FROM companies
GROUP BY industry
ORDER BY total_revenue DESC;
```

## Best Practices

### When Using MCP with Copilot:

1. **Be Specific:** Include table names and conditions in your prompts
2. **Iterate:** Start with simple queries and refine them
3. **Validate:** Always review generated queries before execution
4. **Learn:** Ask Copilot to explain complex queries
5. **Safety:** Use read-only mode for production databases

### Tips for Better Results:

- Open relevant SQL files to provide context
- Use `@workspace` to ensure Copilot uses MCP context
- Ask for query explanations to understand the logic
- Request optimization suggestions for slow queries
- Use Copilot to generate test data

## Next Steps

1. **Explore the Data:** Use Copilot Chat to explore the database
2. **Practice Queries:** Try the sample queries above
3. **Optimize:** Ask Copilot to optimize existing queries
4. **Integrate:** Use this pattern in your own projects
5. **Share:** Present this demo to your team

## Additional Resources

- [Model Context Protocol Documentation](https://modelcontextprotocol.io)
- [MCP SQLite Server](https://github.com/modelcontextprotocol/servers/tree/main/src/sqlite)
- [GitHub Copilot Documentation](https://docs.github.com/en/copilot)
- [SQLite Documentation](https://www.sqlite.org/docs.html)

## Feedback and Improvements

Found an issue or have suggestions? Please provide feedback on:
- Database schema improvements
- Additional sample queries
- Better demo scenarios
- Documentation clarity

---

**Happy Coding with MCP! 🚀**
