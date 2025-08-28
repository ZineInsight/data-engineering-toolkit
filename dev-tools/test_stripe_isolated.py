#!/usr/bin/env python3
"""
Test isolé de l'API Stripe via subprocess
"""
import os
import sys
import json
import subprocess
import tempfile
from dotenv import load_dotenv

# Charger les variables d'environnement
load_dotenv('/var/www/Revolutionnary/.env')

STRIPE_SECRET_KEY = os.environ.get('STRIPE_SECRET_KEY')

def call_stripe_api(operation, data):
    """Test de l'appel Stripe"""
    script_content = f'''
import sys
import os
sys.path = [p for p in sys.path if 'Revolutionnary' not in p]

try:
    import stripe
    stripe.api_key = "{STRIPE_SECRET_KEY}"

    if "{operation}" == "create_payment_intent":
        result = stripe.PaymentIntent.create(
            amount={data.get("amount", 999)},
            currency='eur',
            metadata={data.get("metadata", {})}
        )
        print(f'{{"success": true, "id": "{{}}", "client_secret": "{{}}"'.format(result.id, result.client_secret))
    else:
        print('{{"success": false, "error": "Unknown operation"}}')

except Exception as e:
    print(f'{{"success": false, "error": "{str(e)}"}}')
'''

    try:
        print(f"🔧 Testing Stripe API call: {operation}")
        print(f"📊 Data: {data}")

        with tempfile.NamedTemporaryFile(mode='w', suffix='.py', delete=False) as f:
            f.write(script_content)
            script_path = f.name

        print(f"📝 Script path: {script_path}")

        result = subprocess.run(['/usr/bin/python3', script_path],
                              capture_output=True, text=True, cwd='/tmp')

        print(f"🔄 Return code: {result.returncode}")
        print(f"📤 STDOUT: {result.stdout}")
        print(f"❌ STDERR: {result.stderr}")

        os.unlink(script_path)

        if result.returncode == 0 and result.stdout.strip():
            return json.loads(result.stdout.strip())
        else:
            return {'success': False, 'error': result.stderr or 'No output'}

    except Exception as e:
        print(f"💥 Exception in call_stripe_api: {e}")
        return {'success': False, 'error': str(e)}

# Test
if __name__ == "__main__":
    test_data = {
        'amount': 499,
        'metadata': {'paywall_type': 'guide_unlock', 'user_id': 'test_debug'}
    }

    result = call_stripe_api('create_payment_intent', test_data)
    print(f"🎯 Final result: {result}")
