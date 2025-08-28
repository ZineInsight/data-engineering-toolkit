#!/bin/bash
# 🇨🇦 TEST-CANADA-RESIDENTS.SH - Tests complets système Canada
# ==========================================================
# Tests API, Frontend et Intégration Canada Residents
# Author: Revolutionary Team | Version: 1.0.0

echo "🇨🇦 DÉMARRAGE TESTS CANADA RESIDENTS"
echo "===================================="

# Configuration
BASE_URL="https://zineinsight.com/api"
if [[ "$1" == "--local" ]]; then
    BASE_URL="http://localhost:8000/api"
    echo "🔧 Mode LOCAL activé: $BASE_URL"
fi

echo "🎯 Endpoint de base: $BASE_URL"

# ==========================================
# 🏥 TEST 1: HEALTH CHECK CANADA
# ==========================================
echo ""
echo "🏥 TEST 1: Health Check Canada Residents"
echo "----------------------------------------"

HEALTH_RESPONSE=$(curl -s -w "%{http_code}" "$BASE_URL/canada-residents/health")
HTTP_STATUS="${HEALTH_RESPONSE: -3}"
HEALTH_BODY="${HEALTH_RESPONSE%???}"

if [[ "$HTTP_STATUS" == "200" ]]; then
    echo "✅ Health check: SUCCESS"
    echo "📊 Réponse: $(echo "$HEALTH_BODY" | jq -r '.service + " v" + .version + " - " + (.cities_loaded|tostring) + " villes"')"
else
    echo "❌ Health check: FAILED (HTTP $HTTP_STATUS)"
    echo "📝 Body: $HEALTH_BODY"
fi

# ==========================================
# 🏙️ TEST 2: LISTE DES VILLES CANADA
# ==========================================
echo ""
echo "🏙️ TEST 2: Liste des villes Canada"
echo "----------------------------------"

CITIES_RESPONSE=$(curl -s -w "%{http_code}" "$BASE_URL/canada-residents/cities")
HTTP_STATUS="${CITIES_RESPONSE: -3}"
CITIES_BODY="${CITIES_RESPONSE%???}"

if [[ "$HTTP_STATUS" == "200" ]]; then
    echo "✅ Liste villes: SUCCESS"
    CITIES_COUNT=$(echo "$CITIES_BODY" | jq -r '.count')
    TOP_CITIES=$(echo "$CITIES_BODY" | jq -r '.cities[0:3][] | .name + " (" + .province + ")"')
    echo "📊 Nombre de villes: $CITIES_COUNT"
    echo "🏆 Top 3 villes:"
    echo "$TOP_CITIES" | sed 's/^/   /'
else
    echo "❌ Liste villes: FAILED (HTTP $HTTP_STATUS)"
    echo "📝 Body: $CITIES_BODY"
fi

# ==========================================
# 📊 TEST 3: CRITÈRES ALGORITHME CANADA
# ==========================================
echo ""
echo "📊 TEST 3: Critères algorithme Canada"
echo "------------------------------------"

CRITERIA_RESPONSE=$(curl -s -w "%{http_code}" "$BASE_URL/canada-residents/criteria")
HTTP_STATUS="${CRITERIA_RESPONSE: -3}"
CRITERIA_BODY="${CRITERIA_RESPONSE%???}"

if [[ "$HTTP_STATUS" == "200" ]]; then
    echo "✅ Critères: SUCCESS"
    CRITERIA_COUNT=$(echo "$CRITERIA_BODY" | jq -r '.criteria_count')
    echo "📊 Nombre de critères: $CRITERIA_COUNT"
    echo "🎯 Exemples de critères:"
    echo "$CRITERIA_BODY" | jq -r '.criteria_definitions | to_entries[0:3][] | "   " + .key + ": " + .value[0:60] + "..."'
else
    echo "❌ Critères: FAILED (HTTP $HTTP_STATUS)"
    echo "📝 Body: $CRITERIA_BODY"
fi

# ==========================================
# 🧠 TEST 4: ANALYSE PROFIL ÉTUDIANT CANADA
# ==========================================
echo ""
echo "🧠 TEST 4: Analyse profil étudiant Canada"
echo "----------------------------------------"

# Profil test: étudiant budget serré, recherche opportunités
STUDENT_PAYLOAD='{
    "canada_main_priority": "cost_optimization",
    "canada_age_profile": "student_young",
    "canada_monthly_budget": "budget_tight",
    "canada_work_situation": "job_search",
    "canada_housing_preference": "budget_priority",
    "canada_transport_preference": "public_transport_fan",
    "canada_climate_preference": "climate_adaptable",
    "canada_social_scene": "arts_culture",
    "canada_family_situation": "single_no_children",
    "canada_deal_breaker": "cost_too_high"
}'

STUDENT_RESPONSE=$(curl -s -w "%{http_code}" -X POST \
    -H "Content-Type: application/json" \
    -d "$STUDENT_PAYLOAD" \
    "$BASE_URL/canada-residents/recommendations")

HTTP_STATUS="${STUDENT_RESPONSE: -3}"
STUDENT_BODY="${STUDENT_RESPONSE%???}"

if [[ "$HTTP_STATUS" == "200" ]]; then
    echo "✅ Analyse étudiant: SUCCESS"
    echo "🎯 Recommandations:"
    echo "$STUDENT_BODY" | jq -r '.recommendations[] | "   " + (.rank|tostring) + ". " + .city + " (" + .province + ") - " + (.score_percentage|tostring) + "%"'
    echo "🔍 Raisons principales:"
    echo "$STUDENT_BODY" | jq -r '.recommendations[0:2][] | "   • " + .recommendation_reason'
else
    echo "❌ Analyse étudiant: FAILED (HTTP $HTTP_STATUS)"
    echo "📝 Body: $STUDENT_BODY"
fi

# ==========================================
# 💼 TEST 5: ANALYSE PROFIL TECH CANADA
# ==========================================
echo ""
echo "💼 TEST 5: Analyse profil tech Canada"
echo "------------------------------------"

# Profil test: tech professionnel, budget confortable, carrière
TECH_PAYLOAD='{
    "canada_main_priority": "career_growth",
    "canada_age_profile": "young_professional",
    "canada_monthly_budget": "budget_comfortable",
    "canada_work_situation": "stable_employment",
    "canada_housing_preference": "downtown_condo",
    "canada_transport_preference": "walk_bike_priority",
    "canada_climate_preference": "mild_coastal",
    "canada_social_scene": "outdoor_sports",
    "canada_family_situation": "couple_no_children",
    "canada_deal_breaker": "harsh_winter"
}'

TECH_RESPONSE=$(curl -s -w "%{http_code}" -X POST \
    -H "Content-Type: application/json" \
    -d "$TECH_PAYLOAD" \
    "$BASE_URL/canada-residents/recommendations")

HTTP_STATUS="${TECH_RESPONSE: -3}"
TECH_BODY="${TECH_RESPONSE%???}"

if [[ "$HTTP_STATUS" == "200" ]]; then
    echo "✅ Analyse tech: SUCCESS"
    echo "🎯 Recommandations tech:"
    echo "$TECH_BODY" | jq -r '.recommendations[] | "   " + (.rank|tostring) + ". " + .city + " (" + .province + ") - " + (.score_percentage|tostring) + "%"'

    # Vérifier que Vancouver/Toronto sont bien en haut pour un profil tech
    TOP_CITY=$(echo "$TECH_BODY" | jq -r '.recommendations[0].city')
    if [[ "$TOP_CITY" == "Vancouver" ]] || [[ "$TOP_CITY" == "Toronto" ]]; then
        echo "🚀 EXCELLENT: $TOP_CITY recommandé pour profil tech (attendu)"
    else
        echo "⚠️ ATTENTION: $TOP_CITY recommandé pour profil tech (vérifier algo)"
    fi
else
    echo "❌ Analyse tech: FAILED (HTTP $HTTP_STATUS)"
    echo "📝 Body: $TECH_BODY"
fi

# ==========================================
# 👨‍👩‍👧‍👦 TEST 6: ANALYSE PROFIL FAMILLE CANADA
# ==========================================
echo ""
echo "👨‍👩‍👧‍👦 TEST 6: Analyse profil famille Canada"
echo "-------------------------------------------"

# Profil test: famille avec enfants, banlieue, écoles
FAMILY_PAYLOAD='{
    "canada_main_priority": "family_focus",
    "canada_age_profile": "established_professional",
    "canada_monthly_budget": "budget_comfortable",
    "canada_work_situation": "stable_employment",
    "canada_housing_preference": "suburban_house",
    "canada_transport_preference": "car_essential",
    "canada_climate_preference": "continental_four_seasons",
    "canada_social_scene": "quiet_community",
    "canada_family_situation": "young_family",
    "canada_deal_breaker": "limited_job_market"
}'

FAMILY_RESPONSE=$(curl -s -w "%{http_code}" -X POST \
    -H "Content-Type: application/json" \
    -d "$FAMILY_PAYLOAD" \
    "$BASE_URL/canada-residents/recommendations")

HTTP_STATUS="${FAMILY_RESPONSE: -3}"
FAMILY_BODY="${FAMILY_RESPONSE%???}"

if [[ "$HTTP_STATUS" == "200" ]]; then
    echo "✅ Analyse famille: SUCCESS"
    echo "🎯 Recommandations famille:"
    echo "$FAMILY_BODY" | jq -r '.recommendations[] | "   " + (.rank|tostring) + ". " + .city + " (" + .province + ") - " + (.score_percentage|tostring) + "%"'

    # Analyser les forces recommandées
    echo "💪 Forces identifiées:"
    echo "$FAMILY_BODY" | jq -r '.recommendations[0].strengths[0:3][] | "   • " + .'
else
    echo "❌ Analyse famille: FAILED (HTTP $HTTP_STATUS)"
    echo "📝 Body: $FAMILY_BODY"
fi

# ==========================================
# 🏥 TEST 7: HEALTH CHECK GLOBAL
# ==========================================
echo ""
echo "🏥 TEST 7: Health Check Global (avec Canada)"
echo "-------------------------------------------"

GLOBAL_HEALTH=$(curl -s -w "%{http_code}" "$BASE_URL/health")
HTTP_STATUS="${GLOBAL_HEALTH: -3}"
GLOBAL_BODY="${GLOBAL_HEALTH%???}"

if [[ "$HTTP_STATUS" == "200" ]]; then
    echo "✅ Health global: SUCCESS"

    # Vérifier que Canada est présent
    CANADA_STATUS=$(echo "$GLOBAL_BODY" | jq -r '.services.canada_residents.status // "missing"')
    if [[ "$CANADA_STATUS" == "healthy" ]]; then
        echo "🇨🇦 Service Canada: HEALTHY"
        CANADA_CITIES=$(echo "$GLOBAL_BODY" | jq -r '.services.canada_residents.cities')
        echo "📊 Villes Canada: $CANADA_CITIES"
    else
        echo "❌ Service Canada: $CANADA_STATUS"
    fi
else
    echo "❌ Health global: FAILED (HTTP $HTTP_STATUS)"
fi

# ==========================================
# 📈 RÉSUMÉ DES TESTS
# ==========================================
echo ""
echo "📈 RÉSUMÉ DES TESTS CANADA"
echo "========================="
echo "🏥 Health Check Canada: $(if [[ -n "$HEALTH_BODY" ]]; then echo "✅ OK"; else echo "❌ FAIL"; fi)"
echo "🏙️ Liste Villes: $(if [[ -n "$CITIES_COUNT" ]]; then echo "✅ OK ($CITIES_COUNT villes)"; else echo "❌ FAIL"; fi)"
echo "📊 Critères: $(if [[ -n "$CRITERIA_COUNT" ]]; then echo "✅ OK ($CRITERIA_COUNT critères)"; else echo "❌ FAIL"; fi)"
echo "🎓 Test Étudiant: $(if echo "$STUDENT_BODY" | jq -e '.recommendations[0]' > /dev/null 2>&1; then echo "✅ OK"; else echo "❌ FAIL"; fi)"
echo "💼 Test Tech: $(if echo "$TECH_BODY" | jq -e '.recommendations[0]' > /dev/null 2>&1; then echo "✅ OK"; else echo "❌ FAIL"; fi)"
echo "👨‍👩‍👧‍👦 Test Famille: $(if echo "$FAMILY_BODY" | jq -e '.recommendations[0]' > /dev/null 2>&1; then echo "✅ OK"; else echo "❌ FAIL"; fi)"
echo "🌐 Health Global: $(if [[ "$CANADA_STATUS" == "healthy" ]]; then echo "✅ OK"; else echo "❌ FAIL"; fi)"

echo ""
echo "🇨🇦 Tests Canada Residents terminés !"
echo "Usage: ./test-canada-residents.sh [--local]"
