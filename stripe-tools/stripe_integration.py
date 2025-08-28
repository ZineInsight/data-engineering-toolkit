#!/usr/bin/env python3
"""
🚀 STRIPE INTEGRATION MODULE
Revolutionary Platform - Real Payments

Ce module évite les conflits avec le dossier platform/
"""

import os
import sys
import json
from typing import Dict, Any, Optional

# Ajouter le chemin du backend pour les imports
backend_path = '/var/www/Revolutionnary/platform/backend'
if backend_path not in sys.path:
    sys.path.insert(0, backend_path)

try:
    import stripe
    STRIPE_AVAILABLE = True
    print("✅ Stripe library imported successfully")
except ImportError as e:
    STRIPE_AVAILABLE = False
    print(f"❌ Stripe import error: {e}")
    print("💡 Will attempt to install stripe if needed...")

# Configuration Stripe
class StripeConfig:
    """Configuration centralisée pour Stripe"""

    # 🔑 Clés Stripe (TEST MODE)
    PUBLISHABLE_KEY = "pk_test_..."  # TODO: Ajouter la vraie clé publique
    SECRET_KEY = "sk_test_..."       # TODO: Ajouter la vraie clé secrète
    WEBHOOK_SECRET = "whsec_..."     # TODO: Ajouter le secret webhook

    # 💰 Prix des paywalls (en centimes)
    PAYWALL_PRICES = {
        'guide_unlock': 499,      # 4.99€
        'country_access': 1499,   # 14.99€
        'unlimited_analyses': 999, # 9.99€
        'premium_insights': 2999, # 29.99€
        'export_pdf': 299         # 2.99€
    }

    # 🌍 Configuration générale
    CURRENCY = 'eur'
    SUCCESS_URL = 'http://localhost:8080/dashboard.html?payment=success'
    CANCEL_URL = 'http://localhost:8080/dashboard.html?payment=cancelled'

class StripeManager:
    """Gestionnaire des paiements Stripe"""

    def __init__(self):
        if not STRIPE_AVAILABLE:
            raise ImportError("Stripe library not available")

        stripe.api_key = StripeConfig.SECRET_KEY
        self.config = StripeConfig()

    def create_checkout_session(self, paywall_type: str, user_id: str, session_id: str) -> Dict[str, Any]:
        """
        🛒 Créer une session Stripe Checkout
        """
        try:
            if paywall_type not in self.config.PAYWALL_PRICES:
                raise ValueError(f"Unknown paywall type: {paywall_type}")

            price = self.config.PAYWALL_PRICES[paywall_type]

            # Créer la session Checkout
            checkout_session = stripe.checkout.Session.create(
                payment_method_types=['card'],
                line_items=[{
                    'price_data': {
                        'currency': self.config.CURRENCY,
                        'product_data': {
                            'name': self._get_product_name(paywall_type),
                            'description': self._get_product_description(paywall_type),
                        },
                        'unit_amount': price,
                    },
                    'quantity': 1,
                }],
                mode='payment',
                success_url=self.config.SUCCESS_URL + f'&session_id={session_id}',
                cancel_url=self.config.CANCEL_URL,
                metadata={
                    'paywall_type': paywall_type,
                    'user_id': user_id,
                    'session_id': session_id
                }
            )

            return {
                'success': True,
                'checkout_url': checkout_session.url,
                'stripe_session_id': checkout_session.id
            }

        except Exception as e:
            return {
                'success': False,
                'error': str(e)
            }

    def create_payment_intent(self, paywall_type: str, user_id: str) -> Dict[str, Any]:
        """
        💳 Créer un Payment Intent pour paiement direct
        """
        try:
            if paywall_type not in self.config.PAYWALL_PRICES:
                raise ValueError(f"Unknown paywall type: {paywall_type}")

            price = self.config.PAYWALL_PRICES[paywall_type]

            intent = stripe.PaymentIntent.create(
                amount=price,
                currency=self.config.CURRENCY,
                metadata={
                    'paywall_type': paywall_type,
                    'user_id': user_id
                }
            )

            return {
                'success': True,
                'client_secret': intent.client_secret,
                'payment_intent_id': intent.id
            }

        except Exception as e:
            return {
                'success': False,
                'error': str(e)
            }

    def verify_payment(self, payment_intent_id: str) -> Dict[str, Any]:
        """
        ✅ Vérifier le statut d'un paiement
        """
        try:
            intent = stripe.PaymentIntent.retrieve(payment_intent_id)

            return {
                'success': True,
                'status': intent.status,
                'amount_received': intent.amount_received,
                'currency': intent.currency,
                'metadata': intent.metadata
            }

        except Exception as e:
            return {
                'success': False,
                'error': str(e)
            }

    def handle_webhook(self, payload: str, sig_header: str) -> Dict[str, Any]:
        """
        🔗 Traiter les webhooks Stripe
        """
        try:
            event = stripe.Webhook.construct_event(
                payload, sig_header, self.config.WEBHOOK_SECRET
            )

            # Traiter les événements importants
            if event['type'] == 'payment_intent.succeeded':
                payment_intent = event['data']['object']
                return self._handle_payment_success(payment_intent)

            elif event['type'] == 'payment_intent.payment_failed':
                payment_intent = event['data']['object']
                return self._handle_payment_failure(payment_intent)

            return {'success': True, 'processed': True}

        except ValueError as e:
            return {'success': False, 'error': f'Invalid payload: {e}'}
        except stripe.error.SignatureVerificationError as e:
            return {'success': False, 'error': f'Invalid signature: {e}'}

    def _handle_payment_success(self, payment_intent: Dict) -> Dict[str, Any]:
        """Gérer le succès d'un paiement"""
        metadata = payment_intent.get('metadata', {})

        return {
            'success': True,
            'event': 'payment_success',
            'paywall_type': metadata.get('paywall_type'),
            'user_id': metadata.get('user_id'),
            'amount': payment_intent.get('amount_received', 0),
            'currency': payment_intent.get('currency')
        }

    def _handle_payment_failure(self, payment_intent: Dict) -> Dict[str, Any]:
        """Gérer l'échec d'un paiement"""
        metadata = payment_intent.get('metadata', {})

        return {
            'success': True,
            'event': 'payment_failure',
            'paywall_type': metadata.get('paywall_type'),
            'user_id': metadata.get('user_id'),
            'error': payment_intent.get('last_payment_error', {}).get('message')
        }

    def _get_product_name(self, paywall_type: str) -> str:
        """Noms des produits pour Stripe"""
        names = {
            'guide_unlock': '🔓 Guide Premium Unlock',
            'country_access': '🌍 Country Data Access',
            'unlimited_analyses': '🎯 Unlimited Analyses',
            'premium_insights': '💎 Premium Insights',
            'export_pdf': '📄 PDF Export Feature'
        }
        return names.get(paywall_type, f'Premium Feature: {paywall_type}')

    def _get_product_description(self, paywall_type: str) -> str:
        """Descriptions des produits pour Stripe"""
        descriptions = {
            'guide_unlock': 'Accès permanent à nos guides premium exclusifs',
            'country_access': 'Débloquer les données analytiques pour tous les pays',
            'unlimited_analyses': 'Analyses illimitées et insights avancés',
            'premium_insights': 'Rapports IA personnalisés et métriques avancées',
            'export_pdf': 'Export de tous vos rapports en format PDF'
        }
        return descriptions.get(paywall_type, 'Premium feature access')

# 🧪 Fonctions de test
def test_stripe_integration():
    """Tester l'intégration Stripe"""
    print("🧪 Testing Stripe Integration...")

    if not STRIPE_AVAILABLE:
        print("❌ Stripe not available. Installing...")
        try:
            import subprocess
            result = subprocess.run([sys.executable, '-m', 'pip', 'install', 'stripe'],
                                  capture_output=True, text=True)
            if result.returncode == 0:
                print("✅ Stripe installed successfully")
                # Retry import
                import stripe
                STRIPE_AVAILABLE = True
            else:
                print(f"❌ Installation failed: {result.stderr}")
                return False
        except Exception as e:
            print(f"❌ Installation error: {e}")
            return False

    try:
        manager = StripeManager()
        print("✅ StripeManager initialized")

        # Test configuration
        print(f"💰 Paywall prices configured: {len(manager.config.PAYWALL_PRICES)} types")
        print(f"🔑 API Key configured: {'sk_test_' in manager.config.SECRET_KEY}")

        return True
    except Exception as e:
        print(f"❌ Stripe test failed: {e}")
        return False

if __name__ == "__main__":
    test_stripe_integration()
