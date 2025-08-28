# 🔧 Data Engineering Toolkit

> **Scripts et outils** - Boîte à outils complète pour le data engineering

## 🎯 Vue d'ensemble

Collection d'outils, scripts et utilitaires pour automatiser les tâches de data engineering, déploiement et maintenance des systèmes de données.

## 📦 Contenu du toolkit

### 🚀 **scripts/** - Scripts de production

- `go.sh` - Script de démarrage universel
- `optimize.sh` - Optimisation performance
- `production-mode.sh` - Mode production
- `cleanup-empty.sh` - Nettoyage automatisé
- `add-country-ids.py` - Ajout IDs pays
- `fix-analysis-api.py` - Réparation APIs

### 🧪 **dev-tools/** - Outils développement

- `test_stripe_direct.py` - Tests Stripe directs
- `test_stripe_isolated.py` - Tests Stripe isolés
- Scripts de debugging avancés

### 💳 **stripe-tools/** - Intégration Stripe

- `stripe_integration.py` - Module intégration
- `stripe_proxy.py` - Serveur proxy Stripe
- Outils de validation paiements

### ✅ **tests/** - Suite de tests

- Tests par pays (Canada, France, Thaïlande...)
- Tests APIs (GA4, Google Ads)
- Scripts de validation complète

## 🚀 Quick Start

```bash
# Installation des dépendances
pip install -r requirements.txt

# Lancer l'environnement complet
./scripts/go.sh

# Mode production
./scripts/production-mode.sh

# Tests complets
./tests/test-thailand-complete.sh
```

## 🛠️ Scripts principaux

### Production

```bash
./scripts/go.sh           # Démarrage rapide
./scripts/optimize.sh     # Optimisation perf
./scripts/production-mode.sh  # Mode production sécurisé
```

### Développement

```bash
./dev-tools/test_stripe_direct.py    # Test Stripe
./tests/test-ga4.sh                  # Test Analytics
./tests/test-google-ads.sh           # Test Ads
```

### Maintenance

```bash
./scripts/cleanup-empty.sh     # Nettoyage files
./scripts/fix-analysis-api.py  # Réparation APIs
```

## 🔧 Configuration

Chaque outil supporte :

- ✅ Variables d'environnement
- ✅ Configuration YAML/JSON
- ✅ Arguments en ligne de commande
- ✅ Logs détaillés
- ✅ Mode debug

## 📊 Monitoring

- **Logs** : Tous les outils génèrent des logs structurés
- **Métriques** : Performance tracking intégré
- **Alertes** : Notifications automatiques sur erreurs
- **Health checks** : Validation système continue

## 🔗 Écosystème ZineInsight

- 🌍 [zineinsight-platform](../zineinsight-platform) - Utilise ces outils
- 📊 [saas-analytics-portfolio](../saas-analytics-portfolio) - Dashboard monitoring
- 🧠 [geo-intelligence-algos](../geo-intelligence-algos) - Algorithmes déployés
- 📚 [case-studies-b2b](../case-studies-b2b) - Documentation usage

---

**Engineering made simple** 🔧⚡
