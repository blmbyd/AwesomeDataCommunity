# AwesomeDataCommunity

## GitHub Copilot Demo Materials for Data Community

This repository contains comprehensive demo materials for presenting GitHub Copilot capabilities to data professionals and developers.

## Contents

### Data Files
- **`cities_worldwide.csv`** - Dataset with 20 major cities including:
  - Geographic coordinates (latitude, longitude)
  - Population data
  - Timezone information
  - Elevation
  - Foundation year
  - Capital city status
  
- **`tech_companies.csv`** - Dataset with 20 tech companies including:
  - Headquarters location with coordinates
  - Employee count
  - Revenue information
  - Industry classification
  - Public/private status
  - Foundation year

### Code Examples
- **`python_examples.py`** - Comprehensive Python examples demonstrating:
  - CSV file reading and parsing
  - Data filtering and transformation
  - Statistical analysis
  - Grouping and aggregation
  - Data export (JSON conversion)
  - Working with multiple datasets

### SQL Examples
- **`sql_queries.sql`** - SQL query examples for optimization demonstrations:
  - N+1 query problems and solutions
  - Index optimization suggestions
  - LIKE query optimizations
  - Subquery to JOIN conversions
  - CTE and window function examples
  - Common query anti-patterns and fixes

### Demo Guide
- **`DEMO_PLAN.md`** - Detailed step-by-step demo plan including:
  - 6 structured demo parts (50 minutes total)
  - Example prompts for each scenario
  - Expected Copilot behaviors
  - Tips and best practices
  - Q&A preparation
  - Customization options for different audiences
  - Backup strategies

## Quick Start

### Prerequisites
- Python 3.7 or higher
- GitHub Copilot extension installed in your IDE

### Running the Python Examples

```bash
python python_examples.py
```

This will demonstrate:
- Reading and analyzing city data
- Filtering by various criteria
- Calculating statistics
- Working with tech company data
- Cross-dataset analysis

## Demo Usage

1. **Read the Demo Plan**: Start with `DEMO_PLAN.md` for a complete walkthrough
2. **Prepare Your Environment**: Ensure Copilot is active in your IDE
3. **Use the CSV Files**: Load them in your IDE to provide context for Copilot
4. **Follow the Prompts**: Use the example prompts from the demo plan
5. **Adapt as Needed**: Customize based on your audience's interests

## Demo Highlights

### Part 1: CSV Analysis (10 min)
Generate Python code to read, filter, and analyze geographic data

### Part 2: Multiple Datasets (8 min)
Work with company data and cross-reference with city data

### Part 3: Complete Examples (7 min)
Generate comprehensive main functions with multiple operations

### Part 4: SQL Optimization (10 min)
Demonstrate query optimization using real-world patterns

### Part 5: Interactive Generation (8 min)
Handle custom requirements and advanced scenarios

### Part 6: Advanced Topics (7 min)
Cover data validation, performance, and error handling

## Files Generated During Demo
- `sample_cities.json` - Example output (gitignored)

## Customization

The demo materials can be adapted for:
- **Beginners**: Focus on basic operations and learning
- **Intermediate**: Complex transformations and optimization
- **Advanced**: Algorithm implementation and system design
- **Domain-specific**: Data science, web development, or DevOps focus

## License

This repository is intended for educational and demonstration purposes.

## Contributing

Feedback and improvements are welcome! Please share your experience using these materials.