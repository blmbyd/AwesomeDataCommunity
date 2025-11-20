# GitHub Copilot Prompts Cheatsheet

## For Data Analysis Tasks

### Reading Data
```python
# Read CSV file and return as list of dictionaries
```
```python
# Load cities data from CSV with error handling
```
```python
# Parse CSV file using pandas
```

### Filtering and Searching
```python
# Filter cities by country name
```
```python
# Find all capital cities in the dataset
```
```python
# Get companies with revenue over 50 billion
```
```python
# Search for cities in a specific timezone
```

### Aggregation and Statistics
```python
# Calculate average population across all cities
```
```python
# Find the city with highest elevation
```
```python
# Sum total revenue of all tech companies
```
```python
# Count cities grouped by continent
```

### Data Transformation
```python
# Convert CSV data to JSON format
```
```python
# Group cities by timezone and count them
```
```python
# Create a dictionary mapping countries to their capitals
```
```python
# Flatten nested data structure
```

### Sorting and Ranking
```python
# Get top N companies by employee count
```
```python
# Sort cities by population in descending order
```
```python
# Rank companies by revenue per employee
```

---

## SQL Query Optimization Prompts

### Index Suggestions
```sql
-- Add comment: "Optimize this query with appropriate indexes"
SELECT * FROM cities WHERE population > 1000000;
```

### Query Rewriting
```sql
-- Add comment: "Rewrite this using JOIN instead of subquery"
SELECT name FROM cities WHERE id IN (SELECT city_id FROM companies);
```

### Performance Improvements
```sql
-- Add comment: "How can this query be optimized?"
SELECT * FROM cities WHERE name LIKE '%New%';
```

### CTE and Window Functions
```sql
-- Add comment: "Convert this to use a CTE"
```
```sql
-- Add comment: "Use window function instead"
```

---

## Advanced Python Prompts

### Validation
```python
# Validate that all required fields exist in the CSV
```
```python
# Check for missing or invalid coordinate values
```
```python
# Ensure population values are positive integers
```

### Distance Calculations
```python
# Calculate distance between two cities using Haversine formula
```
```python
# Find nearest city to given coordinates
```

### Data Export
```python
# Export filtered cities to new CSV file
```
```python
# Save analysis results as formatted report
```

### Visualization
```python
# Create scatter plot of cities by latitude and longitude
```
```python
# Plot bar chart of top 10 companies by revenue
```
```python
# Generate heatmap of company distribution by city
```

---

## Comment-Based Prompts

### Function Documentation
```python
def complex_function():
    """
    # Type three quotes and let Copilot generate docstring
    """
```

### Step-by-Step Comments
```python
# Step 1: Read the CSV file
# Step 2: Filter by population > 5M
# Step 3: Sort by city name
# Step 4: Return top 10
# Let Copilot implement each step
```

### TODO Comments
```python
# TODO: Add error handling for missing files
# TODO: Implement caching for expensive calculations
# TODO: Add logging for debugging
```

---

## Inline Completions

### Variable Names
```python
cities = read_csv('cities_worldwide.csv')
# Type: capital_cities = 
# Copilot suggests: [city for city in cities if city['is_capital'] == 'true']
```

### List Comprehensions
```python
# Type: large_cities = [city for city in cities if
# Let Copilot complete the condition
```

### Dictionary Comprehensions
```python
# Type: city_dict = {city['city_name']:
# Watch Copilot complete the mapping
```

---

## Multi-Line Suggestions

### Class Definitions
```python
class CityAnalyzer:
    """Analyze city data from CSV"""
    # Let Copilot suggest __init__ and methods
```

### Error Handling
```python
try:
    data = read_csv('file.csv')
# Let Copilot add except blocks
```

### Test Functions
```python
def test_read_csv():
    """Test CSV reading functionality"""
    # Let Copilot generate test cases
```

---

## Language-Specific Prompts

### For Pandas
```python
# Read CSV using pandas with proper dtypes
```
```python
# Group by country and aggregate population
```
```python
# Merge two dataframes on city name
```

### For NumPy
```python
# Calculate distance matrix between all cities
```
```python
# Find cities within radius using vectorized operations
```

### For Matplotlib
```python
# Create subplot with multiple visualizations
```
```python
# Format plot with title, labels, and legend
```

---

## Context-Aware Tricks

### Open Multiple Files
1. Open `cities_worldwide.csv`
2. Open `tech_companies.csv`  
3. Start typing function - Copilot knows both structures!

### Use Similar Functions
```python
def read_cities():
    # Implementation
    
def read_companies():
    # Copilot suggests similar pattern
```

### Pattern Recognition
```python
def get_city_by_name(cities, name):
    return [c for c in cities if c['city_name'] == name]

def get_city_by_country(cities, country):
    # Copilot recognizes the pattern
```

---

## Refactoring Prompts

### Extract Function
```python
# Refactor this into a separate function
# [Select code block and type comment]
```

### Improve Efficiency
```python
# Optimize this for better performance
# [Existing code]
```

### Add Type Hints
```python
# Add type hints to this function
def process_data(data):
    # Existing implementation
```

---

## Interactive Prompts (via Copilot Chat)

If using Copilot Chat:

```
Explain how this function works
```
```
What's the time complexity of this algorithm?
```
```
Suggest improvements for this code
```
```
Generate unit tests for this function
```
```
Convert this code to use list comprehension
```
```
What design pattern is this implementing?
```

---

## Best Practices for Prompts

### ✅ DO:
- Be specific and clear
- Provide context with comments
- Open relevant files
- Use descriptive variable names
- Start with function/variable names

### ❌ DON'T:
- Make vague requests
- Expect perfect code without context
- Accept suggestions blindly
- Skip code review
- Forget to test

---

## Example: Building Complete Feature

```python
# Analysis: Find companies in cities with over 5M population

# Step 1: Filter cities by population
def get_large_cities(cities, min_population):
    # Copilot completes
    pass

# Step 2: Find companies in those cities
def get_companies_in_cities(companies, city_names):
    # Copilot completes
    pass

# Step 3: Generate report
def generate_report(companies):
    # Copilot completes
    pass

# Main function
def main():
    # Copilot orchestrates all steps
    pass
```

---

## Experimentation Ideas

Try these to see what Copilot suggests:

```python
# Calculate population density
```
```python
# Find geographic center of all cities
```
```python
# Detect outliers in revenue data
```
```python
# Predict missing elevation values
```
```python
# Cluster cities by geographic proximity
```
```python
# Generate SQL CREATE TABLE from CSV structure
```

---

## Language Examples

### JavaScript/TypeScript
```javascript
// Read CSV file using Node.js
// Parse company data and calculate metrics
// Export results as JSON
```

### SQL
```sql
-- Create optimized query for top companies by city
-- Use window functions to rank within groups
-- Add appropriate indexes
```

### Python + Pandas
```python
# Load CSV into DataFrame with proper types
# Perform groupby aggregation
# Export results with formatting
```

---

## Remember

🎯 **Clear context = Better suggestions**
🎯 **Comments are prompts**
🎯 **File content matters**
🎯 **Function names guide completions**
🎯 **Always review and test**

---

## Quick Reference

| Goal | Start Typing | Copilot Suggests |
|------|-------------|------------------|
| Read CSV | `def read_csv` | Complete function |
| Filter data | `filtered = [x for x in data if` | Completion |
| Calculate | `total = sum(` | Aggregation logic |
| Sort | `sorted(data, key=` | Lambda function |
| Export | `with open('output.csv', 'w') as f:` | CSV writing |
| Docstring | `"""` | Full documentation |
| Test | `def test_` | Test function |
| Error handling | `try:` | Except blocks |

---

**Print this sheet and keep it handy during demos!** 📄
