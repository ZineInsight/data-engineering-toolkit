#!/bin/bash

# 🧪 SCRIPT DE TEST GOOGLE ANALYTICS 4
# Revolutionary Platform - GA4 Testing Script

echo "📊 Testing Google Analytics 4 Integration..."
echo "============================================="

# 1. Vérifier que le dashboard est accessible
echo "🔍 Checking dashboard accessibility..."
if curl -s "http://localhost:8080/dashboard.html" > /dev/null; then
    echo "✅ Dashboard accessible at localhost:8080"
else
    echo "❌ Dashboard not accessible. Start the frontend first."
    exit 1
fi

# 2. Vérifier que les fichiers JS sont présents
echo "🔍 Checking JavaScript files..."
if [ -f "/var/www/Revolutionnary/platform/frontend/spa/js/analytics-config.js" ]; then
    echo "✅ Analytics config found"
else
    echo "❌ Analytics config missing"
    exit 1
fi

if [ -f "/var/www/Revolutionnary/platform/frontend/spa/js/freemium-dashboard.js" ]; then
    echo "✅ Freemium dashboard found"
else
    echo "❌ Freemium dashboard missing"
    exit 1
fi

# 3. Vérifier la configuration GA4 dans le HTML
echo "🔍 Checking GA4 integration in HTML..."
if grep -q "gtag" "/var/www/Revolutionnary/platform/frontend/spa/dashboard.html"; then
    echo "✅ Google Analytics gtag found in HTML"
else
    echo "❌ Google Analytics not found in HTML"
    exit 1
fi

# 4. Test des événements GA4
echo "🧪 Testing GA4 Events..."
cat << 'EOF' > /tmp/test_ga4.js
// Test GA4 events in browser console
console.log('📊 Testing GA4 Events...');

// Test tracking functions
if (typeof window.trackPaywallEvent === 'function') {
    console.log('✅ trackPaywallEvent function available');
} else {
    console.log('❌ trackPaywallEvent function missing');
}

if (typeof window.trackDashboardEvent === 'function') {
    console.log('✅ trackDashboardEvent function available');
} else {
    console.log('❌ trackDashboardEvent function missing');
}

if (typeof window.trackPurchase === 'function') {
    console.log('✅ trackPurchase function available');
} else {
    console.log('❌ trackPurchase function missing');
}

// Test events
try {
    window.trackPaywallEvent('guide_unlock', 'view', 'test_resource');
    console.log('✅ Paywall event test successful');
} catch(e) {
    console.log('❌ Paywall event test failed:', e);
}

try {
    window.trackDashboardEvent('test_action', 'Test Category', 'Test Label', 1);
    console.log('✅ Dashboard event test successful');
} catch(e) {
    console.log('❌ Dashboard event test failed:', e);
}

console.log('📊 GA4 Test completed!');
EOF

echo "✅ GA4 integration test script created at /tmp/test_ga4.js"
echo ""
echo "🚀 Next Steps:"
echo "1. Replace 'G-XXXXXXXXXX' with your real GA4 Measurement ID"
echo "2. Open http://localhost:8080/dashboard.html"
echo "3. Open browser developer tools (F12)"
echo "4. Paste the contents of /tmp/test_ga4.js in the console"
echo "5. Check the Network tab for gtag requests to Google Analytics"
echo ""
echo "📋 GA4 Events to monitor:"
echo "  - paywall_view: When user sees a paywall"
echo "  - paywall_upgrade_click: When user clicks upgrade"
echo "  - paywall_dismiss: When user closes paywall"
echo "  - purchase: When payment is completed"
echo "  - dashboard_load: When dashboard loads with user status"
echo ""
echo "🎯 Real GA4 Setup Instructions:"
echo "1. Go to https://analytics.google.com/"
echo "2. Create a new GA4 property"
echo "3. Get the Measurement ID (G-XXXXXXXXXX format)"
echo "4. Replace in dashboard.html and analytics-config.js"
echo "5. Test with Real-time reports in GA4"

echo "✅ Google Analytics 4 integration completed!"
