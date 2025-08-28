#!/bin/bash

# 🎯 SCRIPT DE TEST GOOGLE ADS CONVERSIONS
# Revolutionary Platform - Google Ads Testing

echo "🎯 Testing Google Ads Conversion Tracking..."
echo "=============================================="

# Vérifier que le tag Google Ads est présent
echo "🔍 Checking Google Ads tag integration..."
if curl -s "http://localhost:8080/dashboard.html" | grep -q "AW-17478118908"; then
    echo "✅ Google Ads tag AW-17478118908 found in HTML"
else
    echo "❌ Google Ads tag not found"
    exit 1
fi

# Vérifier les fonctions de tracking
echo "🔍 Checking tracking functions in HTML..."
if curl -s "http://localhost:8080/dashboard.html" | grep -q "trackPurchase"; then
    echo "✅ trackPurchase function found"
else
    echo "❌ trackPurchase function missing"
fi

if curl -s "http://localhost:8080/dashboard.html" | grep -q "trackPaywallEvent"; then
    echo "✅ trackPaywallEvent function found"
else
    echo "❌ trackPaywallEvent function missing"
fi

# Tester la connexion gtag
echo "🧪 Testing gtag connection..."
GTAG_URL="https://www.googletagmanager.com/gtag/js?id=AW-17478118908"
if curl -s --head "$GTAG_URL" | grep -q "200 OK"; then
    echo "✅ Google Tag Manager script accessible"
else
    echo "⚠️  Google Tag Manager script check failed (normal en dev)"
fi

echo ""
echo "🚀 TESTS MANUELS À EFFECTUER:"
echo "==============================="
echo "1. Ouvrir: http://localhost:8080/dashboard.html"
echo "2. Ouvrir les Developer Tools (F12)"
echo "3. Aller dans l'onglet Console"
echo "4. Tester les conversions:"
echo ""
echo "   // Test conversion guide unlock (4.99€)"
echo "   window.trackPurchase('guide_unlock', 4.99, 'EUR');"
echo ""
echo "   // Test conversion country access (14.99€)"
echo "   window.trackPurchase('country_access', 14.99, 'EUR');"
echo ""
echo "   // Test conversion unlimited (9.99€)"
echo "   window.trackPurchase('unlimited_analyses', 9.99, 'EUR');"
echo ""
echo "5. Vérifier dans l'onglet Network:"
echo "   - Filtrer par 'collect' pour voir les requêtes vers Google"
echo "   - Vérifier que les events 'purchase' et 'conversion' sont envoyés"
echo ""
echo "📊 VÉRIFICATION GOOGLE ADS:"
echo "============================="
echo "1. Aller sur https://ads.google.com/"
echo "2. Outils et paramètres → Mesure → Conversions"
echo "3. Créer les actions de conversion si pas encore fait"
echo "4. Vérifier les conversions test dans 3-6 heures"
echo ""
echo "🎯 PROCHAINES ÉTAPES:"
echo "======================"
echo "1. Configurer les libellés de conversion dans Google Ads"
echo "2. Remplacer les TODO dans le code avec les vrais labels"
echo "3. Tester en production avec de vrais paiements"
echo "4. Optimiser les campagnes basées sur les conversions"
echo ""
echo "✅ Google Ads integration ready for testing!"
echo "📱 Dashboard: http://localhost:8080/dashboard.html"
echo "📖 Setup guide: http://localhost:8080/google-ads-setup.html"

# Vérifier si le backend tourne pour les tests complets
if curl -s http://localhost:8000/health > /dev/null 2>&1; then
    echo ""
    echo "🔥 BONUS: Backend détecté sur port 8000"
    echo "Vous pouvez tester le système freemium complet!"
else
    echo ""
    echo "💡 TIP: Démarrer le backend sur port 8000 pour tester"
    echo "le système freemium avec vrais paywalls"
fi
