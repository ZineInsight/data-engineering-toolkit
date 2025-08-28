#!/usr/bin/env python3
"""
Test direct de l'API Stripe LIVE
"""
import os
import sys
from dotenv import load_dotenv

# Charger les variables d'environnement
load_dotenv('/var/www/Revolutionnary/.env')

# Installer stripe si nécessaire
try:
    import stripe
    print("✅ Module Stripe déjà installé")
except ImportError:
    print("❌ Module Stripe non installé, installation...")
    import subprocess
    subprocess.check_call([sys.executable, '-m', 'pip', 'install', 'stripe'])
    import stripe

# Configuration Stripe
STRIPE_SECRET_KEY = os.environ.get('STRIPE_SECRET_KEY')
print(f"🔑 Stripe Secret Key: {STRIPE_SECRET_KEY[:20]}...")

stripe.api_key = STRIPE_SECRET_KEY

try:
    # Test simple : créer un Payment Intent
    payment_intent = stripe.PaymentIntent.create(
        amount=499,  # 4.99€ en centimes
        currency='eur',
        metadata={
            'paywall_type': 'guide_unlock',
            'user_id': 'test_user_live',
            'test': True
        }
    )

    print("✅ Payment Intent créé avec succès !")
    print(f"   ID: {payment_intent.id}")
    print(f"   Status: {payment_intent.status}")
    print(f"   Amount: {payment_intent.amount} centimes")
    print(f"   Client Secret: {payment_intent.client_secret[:20]}...")

except Exception as e:
    print(f"❌ Erreur lors de la création du Payment Intent: {e}")
    print(f"   Type d'erreur: {type(e).__name__}")
