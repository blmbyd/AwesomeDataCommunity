#!/usr/bin/env python3
"""
Test SQLite Database
This script verifies that the database was created correctly and runs some sample queries.
"""

import sqlite3
import os
import sys


def test_database_exists():
    """Check if database file exists"""
    if not os.path.exists('demo_data.db'):
        print("❌ Error: demo_data.db not found!")
        print("   Run: python3 setup_sqlite_db.py")
        return False
    print("✅ Database file exists")
    return True


def test_tables(conn):
    """Check if required tables exist"""
    cursor = conn.cursor()
    
    cursor.execute("SELECT name FROM sqlite_master WHERE type='table'")
    tables = [row[0] for row in cursor.fetchall()]
    
    required_tables = ['cities', 'companies']
    for table in required_tables:
        if table in tables:
            print(f"✅ Table '{table}' exists")
        else:
            print(f"❌ Table '{table}' missing!")
            return False
    
    return True


def test_data_counts(conn):
    """Check if tables have data"""
    cursor = conn.cursor()
    
    cursor.execute("SELECT COUNT(*) FROM cities")
    cities_count = cursor.fetchone()[0]
    
    cursor.execute("SELECT COUNT(*) FROM companies")
    companies_count = cursor.fetchone()[0]
    
    if cities_count > 0:
        print(f"✅ Cities table has {cities_count} rows")
    else:
        print("❌ Cities table is empty!")
        return False
    
    if companies_count > 0:
        print(f"✅ Companies table has {companies_count} rows")
    else:
        print("❌ Companies table is empty!")
        return False
    
    return True


def run_sample_queries(conn):
    """Run sample queries to verify database functionality"""
    cursor = conn.cursor()
    
    print("\n" + "=" * 60)
    print("Sample Query Results")
    print("=" * 60)
    
    # Query 1: Top 3 cities by population
    print("\n1. Top 3 Cities by Population:")
    cursor.execute("""
        SELECT city_name, country, population 
        FROM cities 
        ORDER BY population DESC 
        LIMIT 3
    """)
    for city, country, pop in cursor.fetchall():
        print(f"   {city}, {country}: {pop:,}")
    
    # Query 2: Top 3 companies by revenue
    print("\n2. Top 3 Companies by Revenue:")
    cursor.execute("""
        SELECT company_name, industry, revenue_billions 
        FROM companies 
        ORDER BY revenue_billions DESC 
        LIMIT 3
    """)
    for company, industry, revenue in cursor.fetchall():
        print(f"   {company} ({industry}): ${revenue}B")
    
    # Query 3: Capital cities count
    print("\n3. Number of Capital Cities:")
    cursor.execute("SELECT COUNT(*) FROM cities WHERE is_capital = 1")
    count = cursor.fetchone()[0]
    print(f"   {count} capital cities")
    
    # Query 4: Industries represented
    print("\n4. Unique Industries:")
    cursor.execute("SELECT COUNT(DISTINCT industry) FROM companies")
    count = cursor.fetchone()[0]
    print(f"   {count} different industries")
    
    # Query 5: Average company revenue
    print("\n5. Average Company Revenue:")
    cursor.execute("SELECT AVG(revenue_billions) FROM companies")
    avg = cursor.fetchone()[0]
    print(f"   ${avg:.2f}B")
    
    print("\n" + "=" * 60)


def get_database_path():
    """Get and display the absolute path to the database"""
    db_path = os.path.abspath('demo_data.db')
    
    print("\n" + "=" * 60)
    print("Database Path for MCP Configuration")
    print("=" * 60)
    print("\nUse this path in your VSCode settings:")
    print(f"\n{db_path}\n")
    
    if os.name == 'nt':  # Windows
        windows_path = db_path.replace('\\', '/')
        print("For Windows, use forward slashes:")
        print(f"{windows_path}\n")
    
    print("=" * 60)


def main():
    """Main test function"""
    print("Testing SQLite Database Setup")
    print("=" * 60 + "\n")
    
    # Test 1: File exists
    if not test_database_exists():
        sys.exit(1)
    
    # Connect to database
    try:
        conn = sqlite3.connect('demo_data.db')
    except Exception as e:
        print(f"❌ Error connecting to database: {e}")
        sys.exit(1)
    
    try:
        # Test 2: Tables exist
        if not test_tables(conn):
            sys.exit(1)
        
        # Test 3: Data exists
        if not test_data_counts(conn):
            sys.exit(1)
        
        # Test 4: Run sample queries
        run_sample_queries(conn)
        
        # Test 5: Show database path
        get_database_path()
        
        print("\n✅ All tests passed! Database is ready to use.")
        print("\nNext steps:")
        print("  1. Copy the database path above")
        print("  2. Follow MCP_QUICK_START.md to configure VSCode")
        print("  3. Start using Copilot with your database!")
        
    except Exception as e:
        print(f"\n❌ Error during testing: {e}")
        sys.exit(1)
    finally:
        conn.close()


if __name__ == "__main__":
    main()
