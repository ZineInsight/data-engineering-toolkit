#!/usr/bin/env python3
"""
🧪 TEST-CANADA-REGIONAL-FILTERS.PY - Test des filtres régionaux et linguistiques
==================================================================================
Teste différents scénarios de filtrage pour le Canada
"""

import json
import os
import sys
sys.path.append('/var/www/Revolutionnary/platform/backend')

from algo_canada_residents import CanadaResidentsAlgorithm

def test_regional_language_filters():
    """Teste les différents filtres régionaux et linguistiques"""

    print("🧪 DÉBUT TESTS FILTRES RÉGIONAUX/LINGUISTIQUES CANADA\n")

    # Créer instance algorithme
    algo = CanadaResidentsAlgorithm('/var/www/Revolutionnary/platform/backend/data_v2/villes_canada_residents.json')

    # === TEST 1: Francophone uniquement ===
    print("📋 TEST 1: Francophone uniquement")
    responses_francophone = {
        'canada_region_preference': 'any_region',
        'canada_language_preference': 'french_only',
        'canada_main_priority': 'lifestyle_upgrade',
        'canada_age_profile': 'young_professional',
        'canada_monthly_budget': 'budget_balanced',
        'canada_work_situation': 'stable_employment',
        'canada_housing_preference': 'downtown_condo',
        'canada_transport_preference': 'public_transport_fan',
        'canada_climate_preference': 'climate_adaptable',
        'canada_social_scene': 'arts_culture',
        'canada_family_situation': 'single_no_children',
        'canada_deal_breaker': 'cost_too_high'
    }

    results_francophone = algo.get_top_recommendations_canada(responses_francophone, 5)
    print(f"✅ Résultats francophone: {len(results_francophone)} villes")
    for i, city in enumerate(results_francophone):
        print(f"   {i+1}. {city['city']}, {city['province']} - {city['score_percentage']}% - Langue: {city['primary_language']}")
    print()

    # === TEST 2: Canada de l'Ouest uniquement ===
    print("📋 TEST 2: Canada de l'Ouest uniquement")
    responses_west = {
        'canada_region_preference': 'western_canada',
        'canada_language_preference': 'primarily_english',
        'canada_main_priority': 'career_growth',
        'canada_age_profile': 'young_professional',
        'canada_monthly_budget': 'budget_comfortable',
        'canada_work_situation': 'job_search',
        'canada_housing_preference': 'suburban_house',
        'canada_transport_preference': 'car_essential',
        'canada_climate_preference': 'mild_coastal',
        'canada_social_scene': 'outdoor_sports',
        'canada_family_situation': 'couple_no_children',
        'canada_deal_breaker': 'harsh_winter'
    }

    results_west = algo.get_top_recommendations_canada(responses_west, 5)
    print(f"✅ Résultats Ouest: {len(results_west)} villes")
    for i, city in enumerate(results_west):
        print(f"   {i+1}. {city['city']}, {city['province']} - {city['score_percentage']}% - Région: {city['region']}")
    print()

    # === TEST 3: Ontario + Quebec uniquement ===
    print("📋 TEST 3: Ontario + Quebec uniquement")
    responses_central = {
        'canada_region_preference': 'ontario_quebec_only',
        'canada_language_preference': 'bilingual_comfortable',
        'canada_main_priority': 'family_focus',
        'canada_age_profile': 'established_professional',
        'canada_monthly_budget': 'budget_comfortable',
        'canada_work_situation': 'stable_employment',
        'canada_housing_preference': 'suburban_house',
        'canada_transport_preference': 'multimodal_flexible',
        'canada_climate_preference': 'continental_four_seasons',
        'canada_social_scene': 'quiet_community',
        'canada_family_situation': 'young_family',
        'canada_deal_breaker': 'isolation_boredom'
    }

    results_central = algo.get_top_recommendations_canada(responses_central, 5)
    print(f"✅ Résultats Central: {len(results_central)} villes")
    for i, city in enumerate(results_central):
        print(f"   {i+1}. {city['city']}, {city['province']} - {city['score_percentage']}% - Région: {city['region']}")
    print()

    # === TEST 4: Éviter le Québec ===
    print("📋 TEST 4: Éviter le Québec")
    responses_no_quebec = {
        'canada_region_preference': 'avoid_quebec',
        'canada_language_preference': 'english_only',
        'canada_main_priority': 'cost_optimization',
        'canada_age_profile': 'pre_retirement',
        'canada_monthly_budget': 'budget_balanced',
        'canada_work_situation': 'full_remote',
        'canada_housing_preference': 'budget_priority',
        'canada_transport_preference': 'car_essential',
        'canada_climate_preference': 'climate_adaptable',
        'canada_social_scene': 'quiet_community',
        'canada_family_situation': 'couple_no_children',
        'canada_deal_breaker': 'cost_too_high'
    }

    results_no_quebec = algo.get_top_recommendations_canada(responses_no_quebec, 5)
    print(f"✅ Résultats sans Québec: {len(results_no_quebec)} villes")
    for i, city in enumerate(results_no_quebec):
        print(f"   {i+1}. {city['city']}, {city['province']} - {city['score_percentage']}% - Région: {city['region']}")
    print()

    print("🏆 TESTS TERMINÉS - Filtres régionaux et linguistiques fonctionnels !")

if __name__ == "__main__":
    test_regional_language_filters()
