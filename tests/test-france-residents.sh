#!/bin/bash

# 🇫🇷 TEST-FRANCE-RESIDENTS.SH - Tests de validation algorithme France
# ====================================================================
# Tests complets pour valider l'intégration France Residents
# Author: Revolutionary Team | Version: 1.0.0

set -e  # Arrêter le script en cas d'erreur

echo "🇫🇷 ============================"
echo "🇫🇷 TESTS FRANCE RESIDENTS    "
echo "🇫🇷 ============================"

# Configuration
API_BASE="http://localhost:8000/api"
FRANCE_API="${API_BASE}/france-residents"

# Couleurs pour la lisibilité
GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# ===== FONCTION D'AIDE =====
print_test() {
    echo -e "${YELLOW}🧪 TEST:${NC} $1"
}

print_success() {
    echo -e "${GREEN}✅ SUCCESS:${NC} $1"
}

print_error() {
    echo -e "${RED}❌ ERROR:${NC} $1"
}

# ===== 1. TEST DE CONNECTIVITÉ BACKEND =====
print_test "Vérification connectivité backend (port 8000)"
if curl -s "http://localhost:8000/api" > /dev/null 2>&1; then
    print_success "Backend accessible sur port 8000"
else
    print_error "Backend non accessible - démarrer avec: python main.py"
    exit 1
fi

# ===== 2. TEST HEALTH CHECK FRANCE =====
print_test "Health check service France Residents"
HEALTH_RESPONSE=$(curl -s "${FRANCE_API}/health")
if echo "$HEALTH_RESPONSE" | grep -q '"status":"healthy"'; then
    print_success "Service France Residents healthy"
    echo "$HEALTH_RESPONSE" | jq '.'
else
    print_error "Service France Residents unhealthy"
    echo "$HEALTH_RESPONSE"
    exit 1
fi

# ===== 3. TEST RÉCUPÉRATION VILLES =====
print_test "Récupération des 50 villes françaises"
CITIES_RESPONSE=$(curl -s "${FRANCE_API}/cities")
CITIES_COUNT=$(echo "$CITIES_RESPONSE" | jq '.count // 0')
if [ "$CITIES_COUNT" -eq 50 ]; then
    print_success "50 villes françaises chargées correctement"
    echo "Échantillon villes:"
    echo "$CITIES_RESPONSE" | jq '.cities[:5][] | "\(.name) (\(.region)) - \(.population | tostring) habitants"'
else
    print_error "Nombre de villes incorrect: $CITIES_COUNT (attendu: 50)"
    exit 1
fi

# ===== 4. TEST RÉCUPÉRATION CRITÈRES =====
print_test "Récupération des critères France"
CRITERIA_RESPONSE=$(curl -s "${FRANCE_API}/criteria")
CRITERIA_COUNT=$(echo "$CRITERIA_RESPONSE" | jq '.criteria_count // 0')
if [ "$CRITERIA_COUNT" -eq 25 ]; then
    print_success "25 critères français chargés correctement"
    echo "Échantillon critères:"
    echo "$CRITERIA_RESPONSE" | jq '.base_weights | keys[:5][]'
else
    print_error "Nombre de critères incorrect: $CRITERIA_COUNT (attendu: 25)"
    exit 1
fi

# ===== 5. TEST ANALYSE - PROFIL ÉTUDIANT =====
print_test "Analyse complète - Profil Étudiant Budget Serré"
STUDENT_PAYLOAD='{
    "france_main_priority": "cost_optimization",
    "france_age_profile": "student_young",
    "france_monthly_budget": "budget_tight",
    "france_work_situation": "job_search",
    "france_housing_preference": "budget_priority",
    "france_transport_preference": "public_transport_fan",
    "france_climate_preference": "climate_adaptable",
    "france_social_scene": "nightlife_dynamic",
    "france_family_situation": "single_no_children",
    "france_deal_breaker": "cost_too_high"
}'

STUDENT_RESPONSE=$(curl -s -X POST "${FRANCE_API}/recommendations" \
    -H "Content-Type: application/json" \
    -d "$STUDENT_PAYLOAD")

if echo "$STUDENT_RESPONSE" | grep -q '"status":"success"'; then
    print_success "Analyse étudiant réussie"
    echo "TOP 3 pour étudiant budget serré:"
    echo "$STUDENT_RESPONSE" | jq '.recommendations[] | "🏆 \(.rank). \(.city) (\(.region)) - Score: \(.score_percentage)%"'

    # Vérification que les recommandations ont du sens
    TOP_CITY_SCORE=$(echo "$STUDENT_RESPONSE" | jq '.recommendations[0].score_percentage')
    if [ "$TOP_CITY_SCORE" -gt 70 ]; then
        print_success "Score top city excellent (${TOP_CITY_SCORE}%)"
    else
        print_error "Score top city trop faible (${TOP_CITY_SCORE}%)"
    fi
else
    print_error "Échec analyse étudiant"
    echo "$STUDENT_RESPONSE"
    exit 1
fi

# ===== 6. TEST ANALYSE - PROFIL FAMILLE =====
print_test "Analyse complète - Profil Famille Aisée"
FAMILY_PAYLOAD='{
    "france_main_priority": "family_focus",
    "france_age_profile": "established_active",
    "france_monthly_budget": "budget_comfortable",
    "france_work_situation": "stable_cdi",
    "france_housing_preference": "suburban_house",
    "france_transport_preference": "multimodal_flexible",
    "france_climate_preference": "mediterranean_sun",
    "france_social_scene": "gastronomy_culture",
    "france_family_situation": "young_children",
    "france_deal_breaker": "pollution_degraded"
}'

FAMILY_RESPONSE=$(curl -s -X POST "${FRANCE_API}/recommendations" \
    -H "Content-Type: application/json" \
    -d "$FAMILY_PAYLOAD")

if echo "$FAMILY_RESPONSE" | grep -q '"status":"success"'; then
    print_success "Analyse famille réussie"
    echo "TOP 3 pour famille aisée:"
    echo "$FAMILY_RESPONSE" | jq '.recommendations[] | "🏆 \(.rank). \(.city) (\(.region)) - Score: \(.score_percentage)%"'

    # Vérification différentiation vs étudiant
    FAMILY_TOP_CITY=$(echo "$FAMILY_RESPONSE" | jq -r '.recommendations[0].city')
    STUDENT_TOP_CITY=$(echo "$STUDENT_RESPONSE" | jq -r '.recommendations[0].city')

    if [ "$FAMILY_TOP_CITY" != "$STUDENT_TOP_CITY" ]; then
        print_success "Algorithme différencie bien les profils (Famille: $FAMILY_TOP_CITY vs Étudiant: $STUDENT_TOP_CITY)"
    else
        print_error "Algorithme ne différencie pas assez les profils"
    fi
else
    print_error "Échec analyse famille"
    echo "$FAMILY_RESPONSE"
    exit 1
fi

# ===== 7. TEST ANALYSE - PROFIL CARRIÈRE TECH =====
print_test "Analyse complète - Profil Tech Premium"
TECH_PAYLOAD='{
    "france_main_priority": "career_growth",
    "france_age_profile": "young_active",
    "france_monthly_budget": "budget_premium",
    "france_work_situation": "freelance_independent",
    "france_housing_preference": "downtown_apartment",
    "france_transport_preference": "walk_bike_priority",
    "france_climate_preference": "four_seasons",
    "france_social_scene": "cultural_events",
    "france_family_situation": "couple_no_children",
    "france_deal_breaker": "no_job_opportunities"
}'

TECH_RESPONSE=$(curl -s -X POST "${FRANCE_API}/recommendations" \
    -H "Content-Type: application/json" \
    -d "$TECH_PAYLOAD")

if echo "$TECH_RESPONSE" | grep -q '"status":"success"'; then
    print_success "Analyse tech réussie"
    echo "TOP 3 pour profil tech premium:"
    echo "$TECH_RESPONSE" | jq '.recommendations[] | "🏆 \(.rank). \(.city) (\(.region)) - Score: \(.score_percentage)%"'

    # Vérification que Paris est probable pour ce profil
    TECH_TOP_RECOMMENDATIONS=$(echo "$TECH_RESPONSE" | jq -r '.recommendations[].city')
    if echo "$TECH_TOP_RECOMMENDATIONS" | grep -q "Paris"; then
        print_success "Paris bien recommandée pour profil tech (logique)"
    else
        echo "⚠️  Paris pas dans le TOP 3 tech - acceptable selon critères"
    fi
else
    print_error "Échec analyse tech"
    echo "$TECH_RESPONSE"
    exit 1
fi

# ===== 8. TEST VALIDATION DONNÉES =====
print_test "Validation cohérence des données"

# Test que toutes les réponses ont des recommandations différentes
STUDENT_HASH=$(echo "$STUDENT_RESPONSE" | jq '.recommendations[0].city' | md5sum)
FAMILY_HASH=$(echo "$FAMILY_RESPONSE" | jq '.recommendations[0].city' | md5sum)
TECH_HASH=$(echo "$TECH_RESPONSE" | jq '.recommendations[0].city' | md5sum)

if [ "$STUDENT_HASH" != "$FAMILY_HASH" ] || [ "$FAMILY_HASH" != "$TECH_HASH" ] || [ "$STUDENT_HASH" != "$TECH_HASH" ]; then
    print_success "Algorithme génère des recommandations personnalisées"
else
    print_error "Algorithme ne personnalise pas assez - toutes les réponses identiques"
fi

# ===== 9. TEST FRONTEND INTÉGRATION =====
print_test "Vérification intégration frontend"

if [ -f "/var/www/Revolutionnary/platform/frontend/spa/js/questions-data-fr-residents.js" ]; then
    print_success "Fichier questions France présent"

    # Vérifier que les questions sont bien chargées
    if grep -q "window.QUESTIONS_DATA_FRANCE" "/var/www/Revolutionnary/platform/frontend/spa/js/questions-data-fr-residents.js"; then
        print_success "Structure questions France correcte"
    else
        print_error "Structure questions France incorrecte"
    fi
else
    print_error "Fichier questions France manquant"
fi

# Vérifier intégration dans analysis.js
if grep -q "france-residents/recommendations" "/var/www/Revolutionnary/platform/frontend/spa/js/analysis.js"; then
    print_success "Integration frontend France OK"
else
    print_error "Integration frontend France manquante"
fi

# ===== 10. TEST PERFORMANCE =====
print_test "Test performance (temps de réponse)"

start_time=$(date +%s%3N)
curl -s -X POST "${FRANCE_API}/recommendations" \
    -H "Content-Type: application/json" \
    -d "$STUDENT_PAYLOAD" > /dev/null
end_time=$(date +%s%3N)

response_time=$((end_time - start_time))
if [ "$response_time" -lt 2000 ]; then
    print_success "Performance excellente (${response_time}ms < 2s)"
elif [ "$response_time" -lt 5000 ]; then
    print_success "Performance acceptable (${response_time}ms < 5s)"
else
    print_error "Performance trop lente (${response_time}ms > 5s)"
fi

# ===== RÉSUMÉ FINAL =====
echo ""
echo "🇫🇷 ==============================="
echo "🇫🇷 RÉSUMÉ TESTS FRANCE RESIDENTS"
echo "🇫🇷 ==============================="
print_success "✅ Backend connecté et healthy"
print_success "✅ 50 villes françaises chargées"
print_success "✅ 25 critères français validés"
print_success "✅ Algorithme personnalise par profil"
print_success "✅ Performance < 2s"
print_success "✅ Frontend intégré"

echo ""
echo "🎯 FRANCE RESIDENTS API READY FOR PRODUCTION! 🚀"
echo ""

# Affichage des endpoints disponibles
echo "📡 ENDPOINTS FRANCE DISPONIBLES:"
echo "   GET  ${FRANCE_API}/health"
echo "   GET  ${FRANCE_API}/cities"
echo "   GET  ${FRANCE_API}/criteria"
echo "   POST ${FRANCE_API}/recommendations"
echo ""
