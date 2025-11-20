# SQLite + MCP Demo - Complete Guide

## What You'll Build

This demo shows how to integrate a SQLite database with GitHub Copilot using the Model Context Protocol (MCP). Once set up, you can:

- Ask Copilot questions about your database in natural language
- Get AI-generated SQL queries
- Receive query optimization suggestions
- Explore data without writing code manually

## Architecture Overview

```
┌─────────────────────┐
│   GitHub Copilot    │
│     (AI Assistant)  │
└──────────┬──────────┘
           │
           │ MCP Protocol
           ▼
┌─────────────────────┐
│   MCP SQLite Server │
│  (Node.js Process)  │
└──────────┬──────────┘
           │
           │ SQL Queries
           ▼
┌─────────────────────┐
│   demo_data.db      │
│  (SQLite Database)  │
└─────────────────────┘
```

## Setup Process

### 1. Automated Setup (Recommended)

**Mac/Linux:**
```bash
./setup_mcp_demo.sh
```

**Windows (PowerShell):**
```powershell
.\setup_mcp_demo.ps1
```

**Manual Setup:**
```bash
# Step 1: Create database
python3 setup_sqlite_db.py

# Step 2: Test database
python3 test_database.py

# Step 3: Configure VSCode (see below)
```

### 2. VSCode Configuration

The MCP server needs to be configured in VSCode settings. Here's the complete configuration:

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
          "/ABSOLUTE/PATH/TO/demo_data.db"
        ]
      }
    }
  }
}
```

**Important:** Use the absolute path shown by `test_database.py`

### 3. Verification

After restarting VSCode, verify the setup:

1. Open Copilot Chat (`Ctrl/Cmd + I`)
2. Type: `@workspace What tables are in my database?`
3. Expected: Copilot describes the `cities` and `companies` tables

## Database Schema

### Cities Table

```sql
CREATE TABLE cities (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    city_name TEXT NOT NULL,
    country TEXT NOT NULL,
    latitude REAL,
    longitude REAL,
    population INTEGER,
    timezone TEXT,
    elevation_m REAL,
    founded_year INTEGER,
    is_capital BOOLEAN,
    UNIQUE(city_name, country)
);
```

**Sample Data:**
- 20 major cities worldwide
- Geographic coordinates
- Population data
- Timezone information
- Capital city status

### Companies Table

```sql
CREATE TABLE companies (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    company_name TEXT NOT NULL UNIQUE,
    headquarters_city TEXT,
    latitude REAL,
    longitude REAL,
    employees INTEGER,
    revenue_billions REAL,
    industry TEXT,
    is_public BOOLEAN,
    founded_year INTEGER
);
```

**Sample Data:**
- 20 tech companies
- Revenue and employee counts
- Industry classifications
- Headquarters locations
- Public/private status

## Demo Scenarios

### Scenario 1: Data Discovery

**Goal:** Explore what data is available

**Prompts:**
```
@workspace What kind of data do we have in this database?
@workspace Show me the schema of the cities table
@workspace How many companies are in each industry?
```

**What Copilot Shows:**
- Table structures
- Column types
- Sample queries
- Data statistics

### Scenario 2: Basic Queries

**Goal:** Generate simple SQL queries

**Prompts:**
```
@workspace Show me all capital cities
@workspace Find companies with over 100,000 employees
@workspace List cities with population over 10 million
```

**Expected Output:**
```sql
-- Capital cities
SELECT city_name, country, population 
FROM cities 
WHERE is_capital = 1 
ORDER BY population DESC;

-- Large companies
SELECT company_name, employees, industry
FROM companies 
WHERE employees > 100000
ORDER BY employees DESC;

-- Large cities
SELECT city_name, country, population
FROM cities
WHERE population > 10000000
ORDER BY population DESC;
```

### Scenario 3: Analytical Queries

**Goal:** Perform data analysis

**Prompts:**
```
@workspace What's the average revenue by industry?
@workspace Compare population of capital vs non-capital cities
@workspace Show the distribution of companies by founding decade
```

**Expected Output:**
```sql
-- Average revenue by industry
SELECT 
    industry,
    COUNT(*) as company_count,
    AVG(revenue_billions) as avg_revenue,
    SUM(revenue_billions) as total_revenue
FROM companies
GROUP BY industry
ORDER BY avg_revenue DESC;

-- Capital vs non-capital
SELECT 
    CASE WHEN is_capital = 1 THEN 'Capital' ELSE 'Non-Capital' END as city_type,
    COUNT(*) as count,
    AVG(population) as avg_population,
    MAX(population) as max_population
FROM cities
GROUP BY is_capital;

-- Companies by decade
SELECT 
    (founded_year / 10) * 10 as decade,
    COUNT(*) as companies_founded,
    AVG(revenue_billions) as avg_revenue
FROM companies
WHERE founded_year IS NOT NULL
GROUP BY decade
ORDER BY decade;
```

### Scenario 4: Query Optimization

**Goal:** Learn to optimize slow queries

**Show Copilot a slow query:**
```sql
SELECT * FROM companies 
WHERE headquarters_city LIKE '%San%';
```

**Ask:**
```
@workspace This query is slow. How can I optimize it?
@workspace What indexes should I create?
```

**Expected Response:**
- Index suggestions
- Query rewrite options
- Explanation of performance issues
- Best practices

### Scenario 5: Complex Joins

**Goal:** Work with multiple tables

**Prompts:**
```
@workspace Show cities with the most companies
@workspace Calculate total revenue by city
@workspace Find tech hubs (cities with 3+ tech companies)
```

**Expected Output:**
```sql
-- Cities with most companies
SELECT 
    c.city_name,
    c.country,
    COUNT(co.company_name) as num_companies
FROM cities c
LEFT JOIN companies co ON c.city_name = co.headquarters_city
GROUP BY c.city_name, c.country
ORDER BY num_companies DESC;

-- Revenue by city
SELECT 
    c.city_name,
    c.country,
    SUM(co.revenue_billions) as total_revenue
FROM cities c
JOIN companies co ON c.city_name = co.headquarters_city
GROUP BY c.city_name, c.country
ORDER BY total_revenue DESC;
```

### Scenario 6: Data Insights

**Goal:** Extract business insights

**Prompts:**
```
@workspace Which industries are most profitable per employee?
@workspace What's the correlation between city size and number of companies?
@workspace Find underserved markets (large cities with few companies)
```

**Expected Insights:**
- Revenue per employee by industry
- Geographic distribution patterns
- Market opportunities
- Growth trends

## Interactive Demo Flow

### 5-Minute Quick Demo

1. **Introduction (30s)**
   - "Today I'll show you how AI can help query databases"
   
2. **Schema Exploration (1m)**
   - Ask: `@workspace What tables do we have?`
   - Show the automatic schema understanding
   
3. **Simple Query (1m)**
   - Ask: `@workspace Show me the top 5 cities by population`
   - Execute the generated query
   
4. **Complex Analysis (1.5m)**
   - Ask: `@workspace Calculate average revenue by industry`
   - Explain the generated query
   
5. **Optimization (1m)**
   - Show a slow query
   - Ask for optimization
   - Compare before/after

### 15-Minute Full Demo

1. **Setup Demo (2m)**
   - Show the simple setup process
   - Explain MCP architecture
   
2. **Data Discovery (3m)**
   - Explore tables and schema
   - Show sample data
   
3. **Query Generation (5m)**
   - Basic filtering
   - Aggregations
   - Joins
   
4. **Optimization (3m)**
   - Identify slow queries
   - Get suggestions
   - Test improvements
   
5. **Q&A (2m)**
   - Answer questions
   - Show advanced features

## Tips for Presenters

### Do's
✅ Start with simple queries
✅ Build complexity gradually
✅ Explain generated SQL
✅ Show both successes and corrections
✅ Engage audience with their questions

### Don'ts
❌ Don't skip the setup explanation
❌ Don't accept queries blindly
❌ Don't rush through examples
❌ Don't ignore errors
❌ Don't overcomplicate early on

### Handling Issues

**If MCP doesn't connect:**
1. Check Node.js installation
2. Verify database path
3. Restart VSCode
4. Show fallback (pre-written queries)

**If queries are wrong:**
1. Explain why (context, clarity)
2. Refine the prompt
3. Show the correction
4. Emphasize review importance

## Practice Exercises

After the demo, users can try:

1. **Beginner:**
   - Find all companies founded after 2000
   - List cities in a specific timezone
   - Calculate total population of capital cities

2. **Intermediate:**
   - Compare revenue across industries
   - Find cities with above-average populations
   - Calculate company density per city

3. **Advanced:**
   - Create a revenue-per-capita report
   - Identify market expansion opportunities
   - Build a comprehensive business dashboard query

## Resources

### Files in This Demo
- `setup_sqlite_db.py` - Database creation script
- `test_database.py` - Database verification script
- `example_queries.sql` - 30+ sample queries
- `setup_mcp_demo.sh` - Automated setup (Mac/Linux)
- `setup_mcp_demo.ps1` - Automated setup (Windows)
- `MCP_QUICK_START.md` - 5-minute setup guide
- `MCP_DEMO_SETUP.md` - Detailed documentation

### External Resources
- [Model Context Protocol](https://modelcontextprotocol.io)
- [MCP SQLite Server](https://github.com/modelcontextprotocol/servers)
- [GitHub Copilot Docs](https://docs.github.com/en/copilot)
- [SQLite Documentation](https://www.sqlite.org/docs.html)

## Common Questions

**Q: Does this work with other databases?**
A: Yes! MCP supports PostgreSQL, MySQL, and other databases through different servers.

**Q: Is my data sent to OpenAI?**
A: Only the schema and query context are sent. Your actual data stays local.

**Q: Can I use this in production?**
A: Use read-only mode for production databases. Always review generated queries.

**Q: What if I don't have Node.js?**
A: Node.js is required for the MCP server. Install from nodejs.org.

**Q: Can I add my own data?**
A: Yes! Modify the CSV files and re-run `setup_sqlite_db.py`.

## Next Steps

1. **Practice:** Try all the demo scenarios
2. **Customize:** Add your own data and queries
3. **Explore:** Try other MCP servers (PostgreSQL, APIs, etc.)
4. **Share:** Demo this to your team
5. **Integrate:** Use MCP in your projects

## Feedback

We'd love to hear about your experience:
- What worked well?
- What was confusing?
- What features would you like to see?
- Any bugs or issues?

---

**Happy demoing with SQLite + MCP! 🚀**
