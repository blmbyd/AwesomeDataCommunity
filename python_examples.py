"""
Python Examples for Data Community Demo
This file contains basic examples for working with CSV files
"""

import csv
import json
from collections import defaultdict
from typing import List, Dict, Any


def read_csv_file(filename: str) -> List[Dict[str, Any]]:
    """
    Read a CSV file and return data as a list of dictionaries
    
    Args:
        filename: Path to the CSV file
    
    Returns:
        List of dictionaries where each dict represents a row
    """
    data = []
    with open(filename, 'r', encoding='utf-8') as file:
        reader = csv.DictReader(file)
        for row in reader:
            data.append(row)
    return data


def filter_by_country(data: List[Dict[str, Any]], country: str) -> List[Dict[str, Any]]:
    """
    Filter cities by country name
    
    Args:
        data: List of city dictionaries
        country: Country name to filter by
    
    Returns:
        Filtered list of cities
    """
    return [city for city in data if city.get('country') == country]


def get_capitals(data: List[Dict[str, Any]]) -> List[Dict[str, Any]]:
    """
    Get all capital cities from the dataset
    
    Args:
        data: List of city dictionaries
    
    Returns:
        List of capital cities
    """
    return [city for city in data if city.get('is_capital', '').lower() == 'true']


def calculate_average_population(data: List[Dict[str, Any]]) -> float:
    """
    Calculate average population across all cities
    
    Args:
        data: List of city dictionaries
    
    Returns:
        Average population
    """
    populations = [int(city['population']) for city in data if city.get('population')]
    return sum(populations) / len(populations) if populations else 0


def group_by_timezone(data: List[Dict[str, Any]]) -> Dict[str, List[str]]:
    """
    Group cities by timezone
    
    Args:
        data: List of city dictionaries
    
    Returns:
        Dictionary with timezone as key and list of city names as value
    """
    grouped = defaultdict(list)
    for city in data:
        timezone = city.get('timezone', 'Unknown')
        city_name = city.get('city_name', 'Unknown')
        grouped[timezone].append(city_name)
    return dict(grouped)


def find_highest_elevation(data: List[Dict[str, Any]]) -> Dict[str, Any]:
    """
    Find the city with highest elevation
    
    Args:
        data: List of city dictionaries
    
    Returns:
        City dictionary with highest elevation
    """
    return max(data, key=lambda x: float(x.get('elevation_m', 0)))


def convert_to_json(data: List[Dict[str, Any]], output_file: str) -> None:
    """
    Convert CSV data to JSON format
    
    Args:
        data: List of dictionaries
        output_file: Path to output JSON file
    """
    with open(output_file, 'w', encoding='utf-8') as file:
        json.dump(data, file, indent=2, ensure_ascii=False)


def get_companies_by_industry(data: List[Dict[str, Any]], industry: str) -> List[Dict[str, Any]]:
    """
    Filter companies by industry
    
    Args:
        data: List of company dictionaries
        industry: Industry name to filter by
    
    Returns:
        Filtered list of companies
    """
    return [company for company in data if company.get('industry') == industry]


def calculate_total_revenue(data: List[Dict[str, Any]]) -> float:
    """
    Calculate total revenue across all companies
    
    Args:
        data: List of company dictionaries
    
    Returns:
        Total revenue in billions
    """
    revenues = [float(company['revenue_billions']) for company in data if company.get('revenue_billions')]
    return sum(revenues)


def get_top_n_by_employees(data: List[Dict[str, Any]], n: int = 5) -> List[Dict[str, Any]]:
    """
    Get top N companies by number of employees
    
    Args:
        data: List of company dictionaries
        n: Number of top companies to return
    
    Returns:
        List of top N companies by employee count
    """
    sorted_data = sorted(data, key=lambda x: int(x.get('employees', 0)), reverse=True)
    return sorted_data[:n]


def main():
    """
    Main function to demonstrate the examples
    """
    # Example 1: Read and display cities
    print("=" * 60)
    print("Example 1: Reading Cities Data")
    print("=" * 60)
    cities = read_csv_file('cities_worldwide.csv')
    print(f"Total cities loaded: {len(cities)}")
    print(f"First city: {cities[0]['city_name']}, {cities[0]['country']}")
    print()
    
    # Example 2: Filter by country
    print("=" * 60)
    print("Example 2: Cities in USA")
    print("=" * 60)
    usa_cities = filter_by_country(cities, 'USA')
    for city in usa_cities:
        print(f"- {city['city_name']}: Population {city['population']}")
    print()
    
    # Example 3: Get capital cities
    print("=" * 60)
    print("Example 3: Capital Cities")
    print("=" * 60)
    capitals = get_capitals(cities)
    print(f"Number of capitals: {len(capitals)}")
    for capital in capitals[:5]:
        print(f"- {capital['city_name']}, {capital['country']}")
    print()
    
    # Example 4: Average population
    print("=" * 60)
    print("Example 4: Average Population")
    print("=" * 60)
    avg_pop = calculate_average_population(cities)
    print(f"Average population: {avg_pop:,.0f}")
    print()
    
    # Example 5: Highest elevation city
    print("=" * 60)
    print("Example 5: Highest Elevation City")
    print("=" * 60)
    highest = find_highest_elevation(cities)
    print(f"{highest['city_name']}, {highest['country']}: {highest['elevation_m']}m")
    print()
    
    # Example 6: Read and analyze tech companies
    print("=" * 60)
    print("Example 6: Tech Companies Analysis")
    print("=" * 60)
    companies = read_csv_file('tech_companies.csv')
    print(f"Total companies loaded: {len(companies)}")
    total_revenue = calculate_total_revenue(companies)
    print(f"Total revenue: ${total_revenue:.1f} billion")
    print()
    
    # Example 7: Top companies by employees
    print("=" * 60)
    print("Example 7: Top 5 Companies by Employee Count")
    print("=" * 60)
    top_companies = get_top_n_by_employees(companies, 5)
    for i, company in enumerate(top_companies, 1):
        print(f"{i}. {company['company_name']}: {company['employees']} employees")
    print()
    
    # Example 8: Group by timezone
    print("=" * 60)
    print("Example 8: Cities Grouped by Timezone")
    print("=" * 60)
    timezone_groups = group_by_timezone(cities)
    for timezone, city_list in list(timezone_groups.items())[:3]:
        print(f"{timezone}: {', '.join(city_list)}")
    print()
    
    # Example 9: Convert to JSON
    print("=" * 60)
    print("Example 9: Converting Data to JSON")
    print("=" * 60)
    convert_to_json(cities[:5], 'sample_cities.json')
    print("Saved first 5 cities to sample_cities.json")
    print()


if __name__ == "__main__":
    main()
