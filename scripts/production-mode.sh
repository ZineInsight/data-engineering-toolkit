#!/bin/bash

# 🏭 ZINEINSIGHT REVOLUTIONARY - MODE PRODUCTION
# ===============================================
# Bascule entre développement et production

set -e

YELLOW='\033[1;33m'
GREEN='\033[0;32m'
BLUE='\033[0;34m'
RED='\033[0;31m'
NC='\033[0m'

show_logo() {
    echo -e "${BLUE}"
    echo "  🏭 PRODUCTION MODE SWITCHER"
    echo "  ==========================="
    echo -e "${NC}"
}

case "$1" in
    "dev")
        show_logo
        echo -e "${YELLOW}🔧 Passage en mode DÉVELOPPEMENT${NC}"

        # Arrêter systemd
        systemctl stop zineinsight-gateway 2>/dev/null || true
        systemctl disable zineinsight-gateway 2>/dev/null || true

        echo -e "${GREEN}✅ Service systemd désactivé${NC}"
        echo -e "${BLUE}🎯 Utilise maintenant : ./go.sh ou ./super.sh${NC}"
        ;;

    "prod")
        show_logo
        echo -e "${YELLOW}🏭 Passage en mode PRODUCTION${NC}"

        # Arrêter nos scripts
        ./go.sh stop 2>/dev/null || true
        pkill -f "python.*8000" 2>/dev/null || true

        # Activer systemd
        systemctl enable zineinsight-gateway
        systemctl start zineinsight-gateway

        echo -e "${GREEN}✅ Service systemd activé${NC}"
        echo -e "${BLUE}🎯 Ton site tourne maintenant via systemd${NC}"
        systemctl status zineinsight-gateway --no-pager
        ;;

    "status")
        show_logo
        echo -e "${YELLOW}📊 État actuel :${NC}"

        if systemctl is-enabled zineinsight-gateway >/dev/null 2>&1; then
            echo -e "${GREEN}🏭 MODE PRODUCTION (systemd actif)${NC}"
            systemctl status zineinsight-gateway --no-pager
        else
            echo -e "${BLUE}🔧 MODE DÉVELOPPEMENT (scripts manuels)${NC}"
            echo "Utilise : ./go.sh ou ./super.sh"
        fi
        ;;

    *)
        show_logo
        echo -e "${YELLOW}Usage:${NC}"
        echo "  $0 dev     - Mode développement (scripts manuels)"
        echo "  $0 prod    - Mode production (systemd auto)"
        echo "  $0 status  - Voir le mode actuel"
        ;;
esac
