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
  <img src="https://img.shields.io/badge/Kotlin-7F52FF?style=for-the-badge&logo=kotlin&logoColor=white" alt="Kotlin" />
  <img src="https://img.shields.io/badge/Architecture-ECS-0078D4?style=for-the-badge" alt="ECS" />
</p>

---

## 🧭 À propos du projet

**FReZ** est un écosystème de mods Hytale conçu pour offrir une expérience de jeu **MMO-RPG immersive et modulaire**.  
Chaque plugin est indépendant, mais s'intègre harmonieusement avec les autres pour former un serveur de jeu de rôle complet — villages, économie, métiers, personnages, PNJ, quêtes et bien plus encore.

> 🏗️ Projet en développement actif · Architecture ECS · Java & Kotlin · Gradle

---

## 🧩 Modules de la Suite FReZ

### 🔧 Couche fondamentale (Core)

| Module | Description | Langage |
|---|---|---|
| [CorePlayer](https://github.com/TeamFReZ/FReZ-Hytale-mod-CorePlayer) | Gestion UUID, cycle de vie joueur — fondation de tous les plugins | Java |
| [Persistence](https://github.com/TeamFReZ/FReZ-Hytale-mod-Persistence) | Sauvegarde asynchrone (MySQL, H2, JSON) via HytaleVault | Java |
| [HUD](https://github.com/TeamFReZ/FReZ-Hytale-mod-Hud) | Interface utilisateur en jeu | Java |

### 🏛️ Gouvernance & Territoire

| Module | Description | Langage |
|---|---|---|
| [LandClaim](https://github.com/TeamFReZ/FReZ-Hytale-mod-LandClaim) | Claims cubiques/cylindriques, sous-claims, règles PvP/PvE | Java |
| [Villages](https://github.com/TeamFReZ/FReZ-Hytale-mod-Villages) | Création de villages, élections, maires, citoyenneté | Java |
| [AccessControl](https://github.com/TeamFReZ/FReZ-Hytale-mod-AccessControl) | Contrôle d'accès aux zones et structures | Kotlin |
| [HytaleGuard](https://github.com/TeamFReZ/HytaleGuard) | Protection de zones avancée | — |

### 💰 Économie & Commerce

| Module | Description | Langage |
|---|---|---|
| [Economy](https://github.com/TeamFReZ/FReZ-Hytale-mod-Economy) | Soldes, transactions sécurisées, API bancaire centrale | Java |
| [Store](https://github.com/TeamFReZ/FReZ-Hytale-mod-Store) | Boutique en jeu et marketplace | Kotlin |
| [Bank-Credit](https://github.com/TeamFReZ/FReZ-Hytale-mod-Bank-Credit) | Système bancaire et crédit joueur | Kotlin |

### 🧑‍🤝‍🧑 RolePlay & Progression

| Module | Description | Langage |
|---|---|---|
| [Character](https://github.com/TeamFReZ/FReZ-Hytale-mod-Character) | Attributs (force, agilité), apparence, compétences | Kotlin |
| [Professions](https://github.com/TeamFReZ/FReZ-Hytale-mod-Professions) | Système de métiers avec XP, niveaux et talents | Java |
| [RPG](https://github.com/TeamFReZ/FReZ-Hytale-mod-RPG) | Méchaniques RPG globales et progression | Kotlin |
| [Dialogue](https://github.com/TeamFReZ/FReZ-Hytale-mod-Dialogue) | Dialogues non-linéaires avec PNJ, choix narratifs | Kotlin |
| [NPC](https://github.com/TeamFReZ/FReZ-Hytale-mod-Npc) | Gestion avancée des PNJ | Java |

### 🌐 Infrastructure & Outils

| Module | Description | Langage |
|---|---|---|
| [FReZ-SiteWeb](https://github.com/TeamFReZ/FReZ-SiteWeb) | Site web officiel du projet | PHP |
| [Nitrado Discord Bot](https://github.com/TeamFReZ/FReZ-Nitrado-Discord-Bot) | Bot Discord pour gérer les serveurs Nitrado (start/stop/status) | JavaScript |

---

## 🏗️ Architecture

```
FReZ Suite
├── 🔧 CorePlayer          ← Base universelle
│   └── Persistence        ← Stockage asynchrone
│       ├── Economy        ← Finances
│       │   ├── Store      ← Commerce
│       │   └── Bank-Credit
│       ├── LandClaim      ← Territoire
│       │   └── Villages   ← Gouvernance
│       ├── Character      ← Personnage
│       │   ├── Professions
│       │   └── RPG
│       └── NPC            ← PNJ
│           └── Dialogue   ← Narration
└── HUD                    ← Interface
```

---

## 🛠️ Stack Technique

- **Langage** : Java 17+ & Kotlin
- **Build** : Gradle (multi-module)
- **Architecture** : ECS (Entity Component System)
- **Base de données** : MySQL / H2 / JSON (configurable)
- **CI/CD** : GitHub Actions
- **Plateforme cible** : Hytale SDK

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
