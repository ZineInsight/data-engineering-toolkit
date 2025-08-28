#!/usr/bin/env python3
"""
🌍 ADD COUNTRY IDS TO CITY DATA
Script pour ajouter automatiquement les country_id à toutes les villes dans les fichiers JSON

Usage: python3 add-country-ids.py
"""

import json
import os
import glob
from pathlib import Path

# 🗺️ MAPPING DES FICHIERS JSON VERS COUNTRY IDS
FILE_TO_COUNTRY_ID = {
    'villes_france_residents.json': 'fr',
    'villes_usa_residents.json': 'us',
    'villes_canada_residents.json': 'ca',
    'villes_uk_residents.json': 'uk',
    'villes_germany_residents.json': 'de',
    'villes_spain_residents.json': 'es',
    'villes_japan_residents.json': 'jp',
    'villes_thailand_residents.json': 'th',
    'villes_morocco_residents.json': 'ma',
    'villes_brazil_residents.json': 'br',
    'villes_australia_residents.json': 'au',
    'villes_mexico_residents.json': 'mx',
    # Fichier world - traitement spécial
    'villes_world.json': 'world'
}

def add_country_ids():
    """Add country_id field to all cities in JSON files"""
    
    # Chemin vers les fichiers JSON
    data_dir = Path('/var/www/Revolutionnary/platform/backend/data_v2')
    
    if not data_dir.exists():
        print(f"❌ Directory {data_dir} does not exist!")
        return
    
    processed_files = 0
    processed_cities = 0
    
    print("🌍 ADDING COUNTRY IDS TO CITY DATA")
    print("=" * 50)
    
    for json_file, country_id in FILE_TO_COUNTRY_ID.items():
        file_path = data_dir / json_file
        
        if not file_path.exists():
            print(f"⚠️  File {json_file} does not exist, skipping...")
            continue
            
        try:
            # Load JSON data
            with open(file_path, 'r', encoding='utf-8') as f:
                data = json.load(f)
            
            # Check if cities exist
            if 'cities' not in data:
                print(f"⚠️  No 'cities' field in {json_file}, skipping...")
                continue
            
            cities_updated = 0
            
            # Add country_id to each city
            for city in data['cities']:
                if 'country_id' not in city:
                    city['country_id'] = country_id
                    cities_updated += 1
                else:
                    # Update existing country_id if different
                    if city['country_id'] != country_id:
                        print(f"🔄 Updating country_id for {city.get('name', 'Unknown')} from {city['country_id']} to {country_id}")
                        city['country_id'] = country_id
                        cities_updated += 1
            
            # Only write if changes were made
            if cities_updated > 0:
                # Update metadata
                if 'metadata' in data:
                    data['metadata']['last_updated'] = '2025-08-25'
                    data['metadata']['country_id_system'] = True
                
                # Write back to file
                with open(file_path, 'w', encoding='utf-8') as f:
                    json.dump(data, f, indent=4, ensure_ascii=False)
                
                print(f"✅ {json_file}: Updated {cities_updated} cities with country_id '{country_id}'")
                processed_files += 1
                processed_cities += cities_updated
            else:
                print(f"✅ {json_file}: All cities already have correct country_id '{country_id}'")
                processed_files += 1
            
        except json.JSONDecodeError as e:
            print(f"❌ Error parsing {json_file}: {e}")
        except Exception as e:
            print(f"❌ Error processing {json_file}: {e}")
    
    print("\n" + "=" * 50)
    print(f"🎯 SUMMARY:")
    print(f"   Files processed: {processed_files}")
    print(f"   Cities updated: {processed_cities}")
    print("✅ Country ID system implementation complete!")

def verify_country_ids():
    """Verify that all cities have country_id field"""
    
    data_dir = Path('/var/www/Revolutionnary/platform/backend/data_v2')
    
    print("\n🔍 VERIFYING COUNTRY ID IMPLEMENTATION")
    print("=" * 50)
    
    total_cities = 0
    cities_with_country_id = 0
    
    for json_file in FILE_TO_COUNTRY_ID.keys():
        file_path = data_dir / json_file
        
        if not file_path.exists():
            continue
            
        try:
            with open(file_path, 'r', encoding='utf-8') as f:
                data = json.load(f)
            
            if 'cities' not in data:
                continue
            
            file_cities = len(data['cities'])
            file_cities_with_id = sum(1 for city in data['cities'] if 'country_id' in city)
            
            total_cities += file_cities
            cities_with_country_id += file_cities_with_id
            
            status = "✅" if file_cities_with_id == file_cities else "❌"
            print(f"{status} {json_file}: {file_cities_with_id}/{file_cities} cities have country_id")
            
        except Exception as e:
            print(f"❌ Error verifying {json_file}: {e}")
    
    print("\n" + "=" * 30)
    print(f"📊 TOTAL: {cities_with_country_id}/{total_cities} cities have country_id")
    
    if cities_with_country_id == total_cities:
        print("🎉 All cities have country_id! System ready for 201 cities.")
    else:
        print(f"⚠️  {total_cities - cities_with_country_id} cities missing country_id")

if __name__ == "__main__":
    print("🚀 Starting country ID implementation...")
    add_country_ids()
    verify_country_ids()
    print("\n🎯 Country ID system ready for international expansion!")
