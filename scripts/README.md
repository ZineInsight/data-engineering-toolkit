# 📁 Scripts Directory

Organisation propre des scripts Revolutionary Platform.

## 🚀 Scripts Principaux

### `start.sh`

**Script MAÎTRE pour le système complet**

- `./start.sh full` → Démarre backend + frontend (recommandé)
- `./start.sh` → Démarre backend seul (auth API)
- `./start.sh test` → Teste les APIs d'authentification
- `./start.sh status` → Affiche le statut du système
- `./start.sh stop` → Arrête tous les services

### `go.sh`

**Frontend seul en mode développement**

- Démarre le frontend sur port 3000
- Connecté au backend auth sur port 8443
- Idéal pour développer l'interface

### `optimize.sh`

**Optimisations et performance**

- Nettoyage cache Python
- Optimisations frontend (service worker, pre-loading)
- Scripts d'optimisation divers

### `production-mode.sh`

**Switch entre développement et production**

- `./production-mode.sh dev` → Mode développement (scripts manuels)
- `./production-mode.sh prod` → Mode production (systemd)
- `./production-mode.sh status` → Voir le mode actuel

## 🔗 Liens Symboliques (Racine)

Pour faciliter l'utilisation, des liens symboliques sont créés à la racine :

```bash
# Utilisation directe depuis la racine
./start full      # = ./scripts/start.sh full
./go             # = ./scripts/go.sh
```

## 📋 Usage Recommandé

1. **Démarrage complet** (le plus courant)

   ```bash
   ./start full
   ```

2. **Backend seul** (pour développement API)

   ```bash
   ./start
   ```

3. **Frontend seul** (pour développement interface)

   ```bash
   ./go
   ```

4. **Test système**

   ```bash
   ./start test
   ```

## 📊 Structure Finale

```
/var/www/Revolutionnary/
├── start -> scripts/start.sh     # Lien symbolique
├── go -> scripts/go.sh          # Lien symbolique
├── scripts/                     # Dossier organisé
│   ├── start.sh                 # Script principal
│   ├── go.sh                    # Frontend dev
│   ├── optimize.sh              # Optimisations
│   ├── production-mode.sh       # Switch dev/prod
│   └── README.md               # Cette documentation
└── ...
```

## ✨ Avantages

- ✅ **Racine propre** : Plus de fichiers .sh qui traînent
- ✅ **Organisation claire** : Tous les scripts dans `/scripts/`
- ✅ **Accès facile** : Liens symboliques pour les scripts principaux
- ✅ **Documentation** : README explicatif
- ✅ **Maintenance** : Structure professionnelle

---

**🎯 Commande la plus utilisée :** `./start full` (système complet)
