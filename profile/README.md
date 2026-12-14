<p align="center">
  <img src="https://avatars.githubusercontent.com/u/257137315?v=4" width="120" alt="TeamFReZ Logo" />
</p>

<h1 align="center">⚔️ TeamFReZ — Hytale MMO-RPG Suite</h1>

<p align="center">
  <strong>Une suite de plugins Hytale modulaire, ambitieuse et open-architecture pour construire des serveurs MMO-RPG complets.</strong>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Hytale-Modding-blueviolet?style=for-the-badge&logo=gamepad" alt="Hytale Modding" />
  <img src="https://img.shields.io/badge/Java-ED8B00?style=for-the-badge&logo=openjdk&logoColor=white" alt="Java" />
  <img src="https://img.shields.io/badge/Architecture-ECS-0078D4?style=for-the-badge" alt="ECS" />
</p>

---

## 🧭 À propos du projet

**FReZ** est un écosystème de mods Hytale conçu pour offrir une expérience de jeu **MMO-RPG immersive et modulaire**.  
Chaque plugin est indépendant, mais s'intègre harmonieusement avec les autres pour former un serveur de jeu de rôle complet — villages, économie, métiers, personnages, PNJ, quêtes et bien plus encore.

> 🏗️ Projet en développement actif · Architecture ECS · Java 25 · Gradle

---

## 🧩 Modules de la Suite FReZ

Statut : 🟢 fonctionnel · 🟡 partiel · 📝 spécifié, pas encore de code · ⚪ réservé (dépôt créé)

### 🔧 Socle

| Module | Description | Statut |
|---|---|---|
| [Persistence](https://github.com/TeamFReZ/FReZ-Hytale-mod-Persistence) | Stockage asynchrone MySQL (HikariCP), repli local JSON | 🟢 |
| [HUD](https://github.com/TeamFReZ/FReZ-Hytale-mod-Hud) | Interface en jeu partagée entre les plugins | 🟢 |

### 🏛️ Territoire & Gouvernance

| Module | Description | Statut |
|---|---|---|
| [LandClaim](https://github.com/TeamFReZ/FReZ-Hytale-mod-LandClaim) | Claims cuboïdes et cylindriques, flags de protection, spawn protégé | 🟢 |
| [Villages](https://github.com/TeamFReZ/FReZ-Hytale-mod-Villages) | Villages admin, parcelles, banque de village, élections | 🟢 |
| [AccessControl](https://github.com/TeamFReZ/FReZ-Hytale-mod-AccessControl) | Contrôle d'accès aux zones et structures | ⚪ |

### 💰 Économie & Commerce

| Module | Description | Statut |
|---|---|---|
| [Economy](https://github.com/TeamFReZ/FReZ-Hytale-mod-Economy) | Soldes et transactions | 🟢 |
| [Shops](https://github.com/TeamFReZ/FReZ-Hytale-mod-Shops) | Boutiques | 🟢 |
| [Store](https://github.com/TeamFReZ/FReZ-Hytale-mod-Store) | Boutique en jeu | ⚪ |
| [Bank-Credit](https://github.com/TeamFReZ/FReZ-Hytale-mod-Bank-Credit) | Banque et crédit | ⚪ |
| [GlobalMarket](https://github.com/TeamFReZ/FReZ-Hytale-mod-GlobalMarket) | Marché entre joueurs | ⚪ |

### 🧑‍🤝‍🧑 RolePlay & Progression

| Module | Description | Statut |
|---|---|---|
| [Professions](https://github.com/TeamFReZ/FReZ-Hytale-mod-Professions) | Métiers avec XP, niveaux et talents | 🟢 |
| [NPC](https://github.com/TeamFReZ/FReZ-Hytale-mod-Npc) | Gestion des PNJ | 🟡 |
| [Character](https://github.com/TeamFReZ/FReZ-Hytale-mod-Character) | Attributs, niveaux, XP | 📝 |
| [Dialogue](https://github.com/TeamFReZ/FReZ-Hytale-mod-Dialogue) | Dialogues avec les PNJ | 📝 |
| [Quetes](https://github.com/TeamFReZ/FReZ-Hytale-mod-Quetes) | Quêtes | 📝 |
| [Events](https://github.com/TeamFReZ/FReZ-Hytale-mod-Events) | Événements du monde | 📝 |
| [Factions](https://github.com/TeamFReZ/FReZ-Hytale-mod-Factions) | Groupes, rangs, alliances | 📝 |
| [RPG](https://github.com/TeamFReZ/FReZ-Hytale-mod-RPG) | Mécaniques RPG globales | ⚪ |
| [Reputation](https://github.com/TeamFReZ/FReZ-Hytale-mod-Reputation) | Réputation par village ou faction | ⚪ |

Autres dépôts réservés : Raids-Donjons, Transports-Caravanes, Agriculture-Elevage, PriorityQueue.

### 📚 Documentation

| Dépôt | Contenu |
|---|---|
| [FReZ-Hytale-MMORPG-Docs](https://github.com/TeamFReZ/FReZ-Hytale-MMORPG-Docs) | Cadre du projet, cahier des charges, gameplay, architecture, roadmap |

---

## 🏗️ Architecture

Chaque plugin est un JAR indépendant. Les dépendances obligatoires sont limitées au socle ; les autres intégrations (HUD, carte…) ne s'activent que si le plugin concerné est présent.

```
Hytale + LuckPerms (permissions)
├── Persistence            ← stockage
│   ├── Economy
│   │   ├── Professions
│   │   ├── Shops
│   │   └── Villages ──┐
│   ├── LandClaim ─────┘   ← territoire
│   └── NPC
└── HUD                    ← intégration optionnelle pour tous
```

---

## 🛠️ Stack Technique

- **Langage** : Java 25
- **Build** : Gradle
- **Architecture** : ECS (Entity Component System)
- **Base de données** : MySQL, repli local JSON
- **Permissions** : LuckPerms
- **CI/CD** : GitHub Actions
- **Plateforme cible** : serveur Hytale

---

## 🤝 Contribuer

Les repositories de plugins sont actuellement **privés** pendant la phase de développement.  
Tu peux cependant :

- ⭐ Suivre les repositories publics
- 🐛 Signaler des bugs sur les repos ouverts
- 💬 Rejoindre la communauté sur Discord
- 🎨 Postuler comme artiste cosmétique

---

## 📜 Licence

Les modules publics sont distribués sous leurs licences respectives (voir chaque repository).  
Le code propriétaire de la suite FReZ reste sous licence restrictive pendant la phase Beta.

---

<p align="center">
  Made with ❤️ by the <strong>TeamFReZ</strong> crew · Hytale Modding Community
</p>
