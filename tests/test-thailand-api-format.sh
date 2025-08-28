#!/bin/bash
# Test rapide de l'API Thailand pour vérifier le format de réponse
echo "🇹🇭 Testing Thailand API response format..."

cd /var/www/Revolutionnary

# Activer l'environnement virtuel
source .venv/bin/activate

# Test de l'endpoint recommendations avec données minimales
echo "📡 Testing /api/thailand-residents/recommendations endpoint..."

curl -s -X POST "http://localhost:8000/api/thailand-residents/recommendations" \
     -H "Content-Type: application/json" \
     -d '{"responses":{"thailand_region_preference":"any_region","thailand_main_priority":"career_growth","thailand_lifestyle_preference":"modern_vibrant","thailand_budget_range":"medium_budget"}}' \
     | python3 -m json.tool

echo ""
echo "✅ Test completed - Check the structure above!"
