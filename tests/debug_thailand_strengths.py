#!/usr/bin/env python3
"""Test Thailand strengths generation"""

import sys
import os
sys.path.append('/var/www/Revolutionnary/platform/backend')

from algo_thailand_residents import ThailandResidentsAlgorithm

def test_thailand_strengths():
    print("🇹🇭 Testing Thailand strengths generation...")

    # Initialize algorithm
    algo = ThailandResidentsAlgorithm('/var/www/Revolutionnary/platform/backend/data_v2/villes_thailand_residents.json')

    # Test responses
    test_responses = {
        'thailand_region_preference': 'any_region',
        'thailand_main_priority': 'career_growth',
        'thailand_monthly_budget': 'medium_budget',
        'thailand_work_environment': 'office_modern'
    }

    print("📊 Test responses:", test_responses)

    # Get recommendations
    result = algo.get_recommendations(test_responses, top_n=2)

    print(f"🔍 Algorithm result status: {result.get('status')}")

    if result.get('status') == 'success' and result.get('recommendations'):
        for i, rec in enumerate(result['recommendations'][:2]):
            print(f"\n🏙️ City {i+1}: {rec['city']} ({rec['region']})")
            print(f"   Score: {rec['score_percentage']}%")
            print(f"   Available keys: {list(rec.keys())}")
            print(f"   Strengths: {rec.get('strengths', 'NOT FOUND')}")
            print(f"   Has strengths: {len(rec.get('strengths', [])) > 0}")

            # Test strengths generation directly
            bangkok = None
            for city in algo.cities_data['cities']:
                if city['name'] == rec['city']:
                    bangkok = city
                    break

            if bangkok:
                # Create user profile
                user_profile = algo.create_user_profile_thailand(test_responses)
                strengths = algo.get_city_strengths_thailand(bangkok, user_profile)
                print(f"   Direct strengths test: {strengths}")

                # Check specific scores
                scores = bangkok['scores']
                print(f"   Key scores:")
                print(f"     street_food_culture: {scores.get('street_food_culture', 0)}")
                print(f"     cultural_scene: {scores.get('cultural_scene', 0)}")
                print(f"     business_environment: {scores.get('business_environment', 0)}")

    else:
        print("❌ No recommendations generated")
        print(f"Full result: {result}")

if __name__ == "__main__":
    test_thailand_strengths()
