#!/usr/bin/env python3
"""
Setup SQLite Database for MCP Demo
This script creates a SQLite database and populates it with data from CSV files.
"""

import sqlite3
import csv
import os


def create_database(db_path='demo_data.db'):
    """
    Create SQLite database with tables for cities and tech companies
    
    Args:
        db_path: Path to the SQLite database file
    """
    # Remove existing database if it exists
    if os.path.exists(db_path):
        os.remove(db_path)
        print(f"Removed existing database: {db_path}")
    
    # Create new database connection
    conn = sqlite3.connect(db_path)
    cursor = conn.cursor()
    
    # Create cities table
    cursor.execute('''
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
    )
    ''')
    
    # Create companies table
    cursor.execute('''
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
    )
    ''')
    
    # Create indexes for better query performance
    cursor.execute('CREATE INDEX idx_cities_country ON cities(country)')
    cursor.execute('CREATE INDEX idx_cities_population ON cities(population)')
    cursor.execute('CREATE INDEX idx_cities_capital ON cities(is_capital)')
    cursor.execute('CREATE INDEX idx_companies_industry ON companies(industry)')
    cursor.execute('CREATE INDEX idx_companies_city ON companies(headquarters_city)')
    
    conn.commit()
    print(f"Created database: {db_path}")
    print("Created tables: cities, companies")
    print("Created indexes for optimized queries")
    
    return conn


def load_cities_data(conn, csv_path='cities_worldwide.csv'):
    """
    Load cities data from CSV into SQLite database
    
    Args:
        conn: SQLite connection object
        csv_path: Path to cities CSV file
    """
    cursor = conn.cursor()
    
    with open(csv_path, 'r', encoding='utf-8') as file:
        reader = csv.DictReader(file)
        count = 0
        
        for row in reader:
            cursor.execute('''
            INSERT INTO cities (
                city_name, country, latitude, longitude, population,
                timezone, elevation_m, founded_year, is_capital
            ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)
            ''', (
                row['city_name'],
                row['country'],
                float(row['latitude']) if row['latitude'] else None,
                float(row['longitude']) if row['longitude'] else None,
                int(row['population']) if row['population'] else None,
                row['timezone'],
                float(row['elevation_m']) if row['elevation_m'] else None,
                int(row['founded_year']) if row['founded_year'] else None,
                row['is_capital'].lower() == 'true' if row['is_capital'] else False
            ))
            count += 1
    
    conn.commit()
    print(f"Loaded {count} cities from {csv_path}")


def load_companies_data(conn, csv_path='tech_companies.csv'):
    """
    Load tech companies data from CSV into SQLite database
    
    Args:
        conn: SQLite connection object
        csv_path: Path to companies CSV file
    """
    cursor = conn.cursor()
    
    with open(csv_path, 'r', encoding='utf-8') as file:
        reader = csv.DictReader(file)
        count = 0
        
        for row in reader:
            cursor.execute('''
            INSERT INTO companies (
                company_name, headquarters_city, latitude, longitude,
                employees, revenue_billions, industry, is_public, founded_year
            ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)
            ''', (
                row['company_name'],
                row['headquarters_city'],
                float(row['latitude']) if row['latitude'] else None,
                float(row['longitude']) if row['longitude'] else None,
                int(row['employees']) if row['employees'] else None,
                float(row['revenue_billions']) if row['revenue_billions'] else None,
                row['industry'],
                row['is_public'].lower() == 'true' if row['is_public'] else False,
                int(row['founded_year']) if row['founded_year'] else None
            ))
            count += 1
    
    conn.commit()
    print(f"Loaded {count} companies from {csv_path}")


def print_database_stats(conn):
    """
    Print statistics about the database
    
    Args:
        conn: SQLite connection object
    """
    cursor = conn.cursor()
    
    print("\n" + "=" * 60)
    print("Database Statistics")
    print("=" * 60)
    
    # Cities count
    cursor.execute("SELECT COUNT(*) FROM cities")
    cities_count = cursor.fetchone()[0]
    print(f"Total cities: {cities_count}")
    
    # Companies count
    cursor.execute("SELECT COUNT(*) FROM companies")
    companies_count = cursor.fetchone()[0]
    print(f"Total companies: {companies_count}")
    
    # Countries count
    cursor.execute("SELECT COUNT(DISTINCT country) FROM cities")
    countries_count = cursor.fetchone()[0]
    print(f"Total countries: {countries_count}")
    
    # Industries count
    cursor.execute("SELECT COUNT(DISTINCT industry) FROM companies")
    industries_count = cursor.fetchone()[0]
    print(f"Total industries: {industries_count}")
    
    # Sample queries
    print("\n" + "=" * 60)
    print("Sample Data")
    print("=" * 60)
    
    print("\nTop 5 cities by population:")
    cursor.execute("""
        SELECT city_name, country, population 
        FROM cities 
        ORDER BY population DESC 
        LIMIT 5
    """)
    for city_name, country, population in cursor.fetchall():
        print(f"  - {city_name}, {country}: {population:,}")
    
    print("\nTop 5 companies by revenue:")
    cursor.execute("""
        SELECT company_name, industry, revenue_billions 
        FROM companies 
        ORDER BY revenue_billions DESC 
        LIMIT 5
    """)
    for company_name, industry, revenue in cursor.fetchall():
        print(f"  - {company_name} ({industry}): ${revenue}B")
    
    print("\n" + "=" * 60)


def main():
    """
    Main function to set up the SQLite database
    """
    print("Setting up SQLite database for MCP demo...")
    print()
    
    # Create database and tables
    conn = create_database('demo_data.db')
    
    # Load data from CSV files
    try:
        load_cities_data(conn, 'cities_worldwide.csv')
        load_companies_data(conn, 'tech_companies.csv')
        
        # Print statistics
        print_database_stats(conn)
        
        print("\n✅ Database setup complete!")
        print("\nYou can now use this database with:")
        print("  1. MCP server (see MCP_DEMO_SETUP.md)")
        print("  2. Direct SQLite queries (sqlite3 demo_data.db)")
        print("  3. Python scripts (import sqlite3)")
        
    except FileNotFoundError as e:
        print(f"\n❌ Error: {e}")
        print("Make sure cities_worldwide.csv and tech_companies.csv are in the current directory.")
    except Exception as e:
        print(f"\n❌ Error: {e}")
    finally:
        conn.close()


if __name__ == "__main__":
    main()
