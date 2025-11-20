# Data Community Demo Plan - GitHub Copilot Demonstration

## Overview
This demo showcases how GitHub Copilot can assist with data-related tasks, including working with CSV files, generating Python code, and optimizing SQL queries.

## Prerequisites
- GitHub Copilot extension installed in your IDE (VS Code, Visual Studio, JetBrains, etc.)
- Python 3.7+ installed
- Basic familiarity with Python and SQL

## Demo Materials
- `cities_worldwide.csv` - Dataset with 20 cities including geographic coordinates and metadata
- `tech_companies.csv` - Dataset with 20 tech companies and their information
- `python_examples.py` - Pre-built Python examples (can be regenerated during demo)
- `sql_queries.sql` - SQL query examples for optimization demos

---

## Part 1: CSV File Analysis Demo (10 minutes)

### Step 1.1: Explore the CSV Files
**Prompt Example:**
```
Read the cities_worldwide.csv file and show me the first 5 rows
```

**What to Show:**
- Open `cities_worldwide.csv` in your IDE
- Let Copilot suggest how to read and display the data
- Highlight the rich dataset with multiple fields (population, timezone, elevation, etc.)

### Step 1.2: Generate Basic Data Loading Function
**Prompt Example:**
```
Create a Python function that reads a CSV file and returns the data as a list of dictionaries
```

**Expected Copilot Suggestion:**
- Function using `csv.DictReader`
- Proper error handling
- Type hints

**Demo Tips:**
- Start typing `def read_csv_file` and let Copilot complete it
- Show how Copilot suggests appropriate imports
- Demonstrate accepting/rejecting suggestions

### Step 1.3: Create Data Filtering Functions
**Prompt Example:**
```
Write a function to filter cities by country name
```

**Follow-up Prompts:**
```
Add a function to get only capital cities
```
```
Create a function to calculate average population
```

**What to Demonstrate:**
- How Copilot understands context from the CSV structure
- Multiple function generations in sequence
- Consistent coding style across suggestions

### Step 1.4: Generate Analysis Functions
**Prompt Example:**
```
Write a function to find the city with the highest elevation
```

**Additional Prompts:**
```
Create a function to group cities by timezone
```
```
Add a function to convert the data to JSON format
```

**Demo Highlights:**
- Complex logic generation
- Use of Python standard library (collections, json)
- Documentation string generation

---

## Part 2: Working with Multiple CSV Files (8 minutes)

### Step 2.1: Explore Second CSV File
**Action:**
- Open `tech_companies.csv`
- Show the different structure (companies vs cities)

### Step 2.2: Generate Company Analysis Functions
**Prompt Examples:**
```
Write a function to filter companies by industry
```
```
Calculate total revenue across all companies
```
```
Get top N companies by number of employees
```

**What to Show:**
- Copilot adapts to different data structures
- Reuse of similar patterns from cities functions
- Proper handling of numeric data types

### Step 2.3: Create Cross-Dataset Analysis
**Prompt Example:**
```
Write a function that finds which cities have the most tech companies as headquarters
```

**Demo Points:**
- Copilot can work with multiple data sources
- Joining data from different files
- More complex business logic

---

## Part 3: Complete Example Generation (7 minutes)

### Step 3.1: Generate Main Function
**Prompt Example:**
```
Create a main function that demonstrates all the functions with the CSV files
```

**What Happens:**
- Copilot generates comprehensive demo code
- Includes print statements and formatting
- Calls all previously created functions

### Step 3.2: Run the Complete Example
**Action:**
```bash
python python_examples.py
```

**Demo Highlights:**
- Show the complete working output
- Highlight how quickly this was generated
- Emphasize code quality and readability

---

## Part 4: SQL Query Optimization Demo (10 minutes)

### Step 4.1: Basic Query Problems
**Setup:**
- Open `sql_queries.sql`
- Show Example 1 (basic query without index)

**Prompt Example:**
```
How can this query be optimized for better performance?
```

**Expected Suggestions:**
- Index recommendations
- Query rewriting tips
- Explain plan analysis

### Step 4.2: N+1 Query Problem
**Demo Scenario:**
- Show Example 2 (subquery in SELECT)

**Prompt Example:**
```
Rewrite this query to avoid the N+1 problem
```

**Expected Copilot Response:**
- Convert subquery to JOIN
- Suggest GROUP BY approach
- Explain performance benefits

### Step 4.3: LIKE Query Optimization
**Scenario:**
- Show Example 4 (leading wildcard LIKE)

**Prompt Example:**
```
This query is slow. How can I optimize it?
```

**Expected Suggestions:**
- Full-text search index
- Alternative search approaches
- Explain why leading wildcards are problematic

### Step 4.4: Complex Query Optimization
**Scenario:**
- Show Example 7 (correlated subquery)

**Prompt Example:**
```
Optimize this query using a CTE or window function
```

**Expected Copilot Response:**
- CTE-based solution
- Window function alternative
- Performance comparison explanation

---

## Part 5: Interactive Code Generation (8 minutes)

### Step 5.1: Custom Requirements
**Prompt Example:**
```
Create a function that calculates the distance between two cities using their coordinates
```

**Demo Points:**
- Copilot can handle domain-specific logic
- May suggest Haversine formula
- Proper mathematical implementation

### Step 5.2: Data Visualization Setup
**Prompt Example:**
```
Write code to create a scatter plot of cities by latitude and longitude
```

**Expected Behavior:**
- Suggests matplotlib or plotly
- Proper data preparation
- Visualization best practices

### Step 5.3: Export Functions
**Prompt Example:**
```
Create a function to export filtered cities to a new CSV file
```

**Demo Points:**
- Copilot understands data manipulation pipeline
- Proper file handling
- Maintains CSV structure

---

## Part 6: Advanced Scenarios (7 minutes)

### Step 6.1: Data Validation
**Prompt Example:**
```
Write a function to validate that all required fields are present in the cities CSV
```

**Expected Features:**
- Field existence checking
- Data type validation
- Error reporting

### Step 6.2: Performance Optimization
**Prompt Example:**
```
Optimize the CSV reading to handle files with millions of rows
```

**Expected Suggestions:**
- Use pandas for large datasets
- Chunked reading
- Memory-efficient processing

### Step 6.3: Error Handling
**Prompt Example:**
```
Add comprehensive error handling to the read_csv_file function
```

**Expected Additions:**
- try-except blocks
- Specific exception types
- Helpful error messages

---

## Demo Tips and Best Practices

### Preparation
1. **Test Everything First:** Run all examples before the demo
2. **Have Backup Code:** Keep the provided files as fallback
3. **Clear Your History:** Start with fresh context for Copilot
4. **Check Extensions:** Ensure Copilot is active and working

### During the Demo
1. **Type Slowly:** Let audience see the suggestions appear
2. **Explain Selections:** Describe why you accept/reject suggestions
3. **Show Alternatives:** Use Ctrl+Enter to see multiple options
4. **Handle Mistakes:** If Copilot suggests wrong code, show how to correct it
5. **Engage Audience:** Ask what they'd like to see generated

### Common Pitfalls to Avoid
1. **Don't Rush:** Take time to explain each suggestion
2. **Don't Accept Blindly:** Review and explain the code
3. **Don't Skip Context:** Show how file content influences suggestions
4. **Don't Ignore Errors:** If code doesn't work, debug it live
5. **Don't Over-Script:** Be ready to adapt based on audience interest

---

## Example Prompt Templates

### For Data Analysis
```
Analyze the [filename] and provide summary statistics
Calculate the [metric] for [data subset]
Find the [superlative] in the dataset
Group the data by [field] and aggregate by [metric]
```

### For Code Generation
```
Create a function that [action] using [technology]
Write a [language] script to [task]
Implement [algorithm] for [purpose]
Generate unit tests for [function]
```

### For Optimization
```
Optimize this [code/query] for [performance/readability]
Refactor this function to be more [efficient/maintainable]
What's wrong with this code and how can I improve it?
Suggest better alternatives to this approach
```

### For Documentation
```
Add docstrings to this function
Explain what this code does
Generate comments for this complex logic
Create a README for this project
```

---

## Q&A Preparation

### Expected Questions and Answers

**Q: Does Copilot always generate perfect code?**
A: No, Copilot is a tool that suggests code based on context. Always review and test suggestions. It's most effective when you provide clear context and prompts.

**Q: Can it work with our proprietary data?**
A: Copilot learns from public repositories but doesn't store or share your private code. It generates suggestions based on patterns, not by memorizing specific code.

**Q: What languages does it support?**
A: Copilot supports all major programming languages, with particularly strong support for Python, JavaScript, TypeScript, Go, Ruby, and C#.

**Q: How much does it cost?**
A: GitHub Copilot has individual and business plans. Check GitHub's pricing page for current costs. Many organizations find significant ROI through increased developer productivity.

**Q: Does it replace developers?**
A: No, it augments developers. Think of it as an AI pair programmer that helps with boilerplate, suggests patterns, and speeds up common tasks. You still need to understand, review, and maintain the code.

---

## Post-Demo Follow-up

### Share Resources
1. Demo repository link
2. GitHub Copilot documentation
3. Best practices guide
4. Community resources

### Provide Exercise Files
- The CSV files from this demo
- Challenge prompts for practice
- Additional dataset suggestions

### Encourage Experimentation
- Try with their own data
- Explore different programming languages
- Share their own discoveries

---

## Success Metrics

Track demo effectiveness by:
- Audience engagement level
- Number of questions asked
- Follow-up requests for trials
- Social media mentions
- Adoption in pilot programs

---

## Customization Options

### For Different Audiences

**Beginners:**
- Focus on basic operations
- Emphasize learning aspect
- Show how Copilot teaches patterns

**Intermediate:**
- Complex data transformations
- Performance optimization
- Testing and debugging

**Advanced:**
- Algorithm implementations
- System design suggestions
- Integration patterns

### For Different Domains

**Data Science:**
- Pandas operations
- Statistical analysis
- Machine learning pipelines

**Web Development:**
- API development
- Database queries
- Frontend components

**DevOps:**
- Infrastructure as code
- Automation scripts
- CI/CD configurations

---

## Backup Demo (If Technical Issues)

If Copilot isn't working:
1. Show pre-generated examples from `python_examples.py`
2. Walk through the SQL optimization patterns
3. Demonstrate via video recording
4. Use screenshots of typical suggestions
5. Focus on conceptual benefits and use cases

---

## Time Management

- **Total Time:** 50 minutes
- **Buffer:** 10 minutes for questions
- **Setup:** 5 minutes before start

**Pacing Guide:**
- If ahead: Add more complex examples
- If behind: Skip advanced scenarios
- Keep Q&A: Always reserve 10 minutes at end

---

## Materials Checklist

Before the demo:
- [ ] All CSV files present and valid
- [ ] Python examples run successfully
- [ ] SQL queries formatted properly
- [ ] IDE configured with Copilot
- [ ] Backup files available
- [ ] Presentation environment tested
- [ ] Screen sharing configured
- [ ] Demo repository accessible
- [ ] Follow-up materials ready
- [ ] Contact information prepared

---

## Additional Resources

### Sample Datasets for Extension
- Weather data with timestamps
- Sales transactions with multiple dimensions
- User activity logs
- Social media metrics
- IoT sensor readings

### Related Tools to Mention
- GitHub Copilot Chat
- GitHub Copilot CLI
- VS Code extensions for data work
- Database management tools

### Community Resources
- GitHub Copilot Discord
- Stack Overflow
- GitHub Community Forum
- Local user groups

---

## Version History
- v1.0 - Initial demo plan created
- Last Updated: 2025-11-20

## Feedback
Please provide feedback to improve this demo plan:
- What worked well?
- What could be improved?
- What additional scenarios would be valuable?
- Any technical issues encountered?
