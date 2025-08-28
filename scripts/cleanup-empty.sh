#!/bin/bash

# 🧹 REVOLUTIONARY CLEANUP - Nettoyage Intelligent
# ===============================================
# Nettoie les fichiers temporaires, caches et logs
# SÉCURISÉ : Ne touche pas aux fichiers importants

set -e

# Couleurs
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'

# Répertoire de base
BASE_DIR="/var/www/Revolutionnary"
cd "$BASE_DIR"

echo -e "${BLUE}"
echo "🧹 REVOLUTIONARY CLEANUP"
echo "========================"
echo "Nettoyage intelligent et sécurisé"
echo -e "${NC}"

# Fonction de confirmation
confirm() {
    read -p "$1 (y/N): " -n 1 -r
    echo
    [[ $REPLY =~ ^[Yy]$ ]]
}

# 1. NETTOYAGE PYTHON CACHE
echo -e "${YELLOW}🐍 Nettoyage cache Python...${NC}"
find . -type d -name "__pycache__" -exec rm -rf {} + 2>/dev/null || true
find . -name "*.pyc" -delete 2>/dev/null || true
find . -name "*.pyo" -delete 2>/dev/null || true
echo "✅ Cache Python nettoyé"

# 2. NETTOYAGE LOGS ANCIENS
echo -e "${YELLOW}📄 Nettoyage logs anciens...${NC}"
find . -name "*.log" -mtime +7 -type f -exec ls -lh {} \; 2>/dev/null | head -5
if find . -name "*.log" -mtime +7 -type f | grep -q .; then
    if confirm "Supprimer les logs de plus de 7 jours ?"; then
        find . -name "*.log" -mtime +7 -delete
        echo "✅ Logs anciens supprimés"
    else
        echo "⏭️ Logs conservés"
    fi
else
    echo "✅ Aucun log ancien trouvé"
fi

# 3. NETTOYAGE FICHIERS TEMPORAIRES
echo -e "${YELLOW}🗑️ Nettoyage fichiers temporaires...${NC}"
find . -name "*.tmp" -delete 2>/dev/null || true
find . -name "*.temp" -delete 2>/dev/null || true
find . -name "*~" -delete 2>/dev/null || true
find . -name "*.swp" -delete 2>/dev/null || true
find . -name "*.swo" -delete 2>/dev/null || true
find . -name ".DS_Store" -delete 2>/dev/null || true
echo "✅ Fichiers temporaires supprimés"

# 4. NETTOYAGE DOSSIERS VIDES
echo -e "${YELLOW}📁 Recherche dossiers vides...${NC}"
EMPTY_DIRS=$(find . -type d -empty -not -path "./.git/*" 2>/dev/null | head -10)
if [ -n "$EMPTY_DIRS" ]; then
    echo "Dossiers vides trouvés :"
    echo "$EMPTY_DIRS"
    if confirm "Supprimer les dossiers vides ?"; then
        find . -type d -empty -not -path "./.git/*" -delete 2>/dev/null || true
        echo "✅ Dossiers vides supprimés"
    else
        echo "⏭️ Dossiers conservés"
    fi
else
    echo "✅ Aucun dossier vide trouvé"
fi

# 5. ANALYSE ESPACE DISQUE
echo -e "${YELLOW}💾 Analyse espace disque...${NC}"
echo "Top 5 des plus gros dossiers :"
du -sh * 2>/dev/null | sort -hr | head -5

# 6. NETTOYAGE NODE_MODULES (si présent)
if [ -d "node_modules" ]; then
    echo -e "${YELLOW}📦 node_modules détecté...${NC}"
    NODE_SIZE=$(du -sh node_modules 2>/dev/null | cut -f1)
    echo "Taille actuelle: $NODE_SIZE"
    if confirm "Supprimer node_modules ? (vous pourrez faire npm install)"; then
        rm -rf node_modules
        echo "✅ node_modules supprimé"
    else
        echo "⏭️ node_modules conservé"
    fi
fi

# 7. OPTIMISATION GIT
echo -e "${YELLOW}🔧 Optimisation Git...${NC}"
if [ -d ".git" ]; then
    git gc --quiet 2>/dev/null || true
    echo "✅ Git optimisé"
fi

# 8. RÉSUMÉ FINAL
echo ""
echo -e "${GREEN}🎉 NETTOYAGE TERMINÉ !${NC}"
echo ""
echo -e "${BLUE}📊 RÉSUMÉ :${NC}"
echo "✅ Cache Python nettoyé"
echo "✅ Fichiers temporaires supprimés"
echo "✅ Logs anciens traités"
echo "✅ Dossiers vides traités"
echo "✅ Git optimisé"
echo ""
echo -e "${YELLOW}💡 Pour revenir à l'état précédent :${NC}"
echo "   git checkout 4e70c67"
echo ""
echo -e "${GREEN}🚀 Système nettoyé et optimisé !${NC}"