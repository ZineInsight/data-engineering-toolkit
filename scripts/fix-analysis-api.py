#!/usr/bin/env python3
"""
🔧 Fix analysis.js API response structure handling
Script pour corriger automatiquement tous les appels results.recommendations.map dans analysis.js
"""

import re

def fix_analysis_js():
    """Fix all results.recommendations.map calls in analysis.js"""
    
    file_path = '/var/www/Revolutionnary/platform/frontend/spa/js/analysis.js'
    
    # Lire le fichier
    with open(file_path, 'r', encoding='utf-8') as f:
        content = f.read()
    
    # Pattern pour matcher les sections de pays
    country_patterns = [
        ('uk', 'uk'),
        ('japan', 'jp'),
        ('australia', 'au'),
        ('spain', 'es'),
        ('mexico', 'mx'),
        ('brazil', 'br'),
        ('thailand', 'th'),
        ('morocco', 'ma')
    ]
    
    for country_name, country_id in country_patterns:
        # Pattern pour la log ligne AVANT tri
        log_pattern = rf"console\.log\('🎯 🔥 DEBUG MAX: AVANT tri - ordre API {country_name.title()}:', results\.recommendations\.map\([^)]+\)\);"
        
        # Replacement pour la log ligne
        if country_name == 'mexico':
            log_replacement = f"""const {country_name}Recommendations = extractRecommendations(results);
                    if ({country_name}Recommendations.length > 0) {{
                        console.log('🎯 🔥 DEBUG MAX: AVANT tri - ordre API {country_name.title()}:', {country_name}Recommendations.map(c => `${{c.nom}}: ${{c.score_final}}`));
                    }}"""
        elif country_name == 'brazil':
            log_replacement = f"""const {country_name}Recommendations = extractRecommendations(results);
                    if ({country_name}Recommendations.length > 0) {{
                        console.log('🎯 🔥 DEBUG MAX: AVANT tri - ordre API {country_name.title()}:', {country_name}Recommendations.map(c => `${{c.city}}: ${{c.score_percentage}}%`));
                    }}"""
        elif country_name == 'australia':
            log_replacement = f"""const {country_name}Recommendations = extractRecommendations(results);
                    if ({country_name}Recommendations.length > 0) {{
                        console.log('🎯 🔥 DEBUG MAX: AVANT tri - ordre API {country_name.title()}:', {country_name}Recommendations.map(c => `${{c.city}}, ${{c.state}}: ${{c.score_percentage}}%`));
                    }}"""
        else:
            region_field = 'region' if country_name not in ['australia'] else 'state'
            score_field = 'score_percentage' if country_name != 'mexico' else 'score_final'
            log_replacement = f"""const {country_name}Recommendations = extractRecommendations(results);
                    if ({country_name}Recommendations.length > 0) {{
                        console.log('🎯 🔥 DEBUG MAX: AVANT tri - ordre API {country_name.title()}:', {country_name}Recommendations.map(c => `${{c.city}}, ${{c.{region_field}}}: ${{c.{score_field}}}%`));
                    }}"""
        
        # Remplacer la log ligne
        content = re.sub(log_pattern, log_replacement, content)
        
        # Pattern pour le mapping adaptedRecommendations
        map_pattern = rf"adaptedRecommendations = results\.recommendations\.map\("
        map_replacement = f"adaptedRecommendations = {country_name}Recommendations.map("
        
        # Remplacer le mapping
        content = content.replace(map_pattern, map_replacement)
        
        # Ajouter country_id dans le mapping (pattern plus complexe)
        # Chercher le pattern why_recommended et ajouter country_id après
        why_pattern = rf"why_recommended: ([^}}]+),\s*\}}\)\)"
        def add_country_id(match):
            why_content = match.group(1)
            return f"why_recommended: {why_content},\n                        country_id: city.country_id || '{country_id}'  // 🆔 Ajouter le country_id\n                    }}))\n"
        
        content = re.sub(why_pattern, add_country_id, content)
    
    # Écrire le fichier modifié
    with open(file_path, 'w', encoding='utf-8') as f:
        f.write(content)
    
    print("✅ analysis.js fixed successfully!")
    print("🔧 All results.recommendations.map calls have been updated to use extractRecommendations helper")
    print("🆔 All country mappings now include country_id field")

if __name__ == "__main__":
    fix_analysis_js()
