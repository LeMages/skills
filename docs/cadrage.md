# Note de cadrage : LeMages/skills

## 1. Pourquoi ce projet

À chaque nouveau projet, je redonne à Claude mes règles de code, de commit, de PR et de rédaction. C'est répétitif, et le résultat change d'un projet à l'autre.

Je centralise donc ces règles dans un repo public et versionné, installable en une commande. Quand je modifie une règle, je le fais à un seul endroit.

### Objectifs

- Installer toutes mes règles en une seule commande.
- Obtenir le même comportement en local et dans les sessions cloud de Claude Code.
- Initialiser un nouveau projet sans réécrire mes règles.

### Hors périmètre

- Les règles propres à un projet (architecture, commandes, vocabulaire métier) : elles restent dans son `CLAUDE.md`.
- Toute information confidentielle : le repo est public. Rien sur le moteur d'Augur, aucune clé, aucune donnée personnelle.
- La compatibilité avec d'autres outils que Claude Code.

## 2. Décisions

| Sujet | Décision |
|---|---|
| Format | Plugin Claude Code, distribué par le repo lui-même (marketplace) |
| Repo | `LeMages/skills`, public |
| Plugin | `kanason`, donc des commandes de la forme `/kanason:commit` |
| Anglais | Skills, code, commentaires, commits, PR |
| Français | Notes de cadrage et rapports, à la première personne |
| Emojis | Aucun, nulle part |
| Mention de Claude | Aucune dans les commits, les PR et les noms de branche |

## 3. Installation

**Usage principal, cloud et local** : j'ajoute le repo une fois sur claude.ai/customize/plugins. Le plugin est alors disponible dans mes sessions cloud et synchronisé avec Claude Code sur mon PC.

**Machine non reliée à mon compte, ou contributeur** :

```
claude plugin install kanason --marketplace LeMages/skills
```

J'utilise une seule des deux méthodes par machine, pour ne pas charger le plugin en double.

## 4. Où vit chaque règle

| Niveau | Contenu | Emplacement |
|---|---|---|
| Toujours actif | Règles absolues : Git, langue, périmètre, dépendances | `CLAUDE.md` du projet, généré par `init` |
| À la demande | Méthode détaillée par sujet | Skills du plugin |
| Propre au projet | Stack, commandes, architecture | `CLAUDE.md` du projet |

Un skill n'est chargé que lorsque la tâche s'y prête. Une règle absolue doit donc toujours figurer dans le `CLAUDE.md`, même si un skill la détaille.

## 5. Règles Git

Elles s'appliquent de la même façon en local et en cloud, et remplacent mes anciennes règles.

### Autorisé

- Créer une branche de travail, toujours depuis un `dev` à jour : `git fetch origin`, puis création depuis `origin/dev`.
- Commiter sur cette branche en suivant Conventional Commits.
- Pousser cette branche.
- Ouvrir une PR vers `dev`.

### Interdit

- Pousser sur `dev`, `staging` ou `main`.
- Ouvrir une PR vers une autre branche que `dev`.
- Approuver ou merger une PR, ou activer l'auto-merge. Je relis et je merge moi-même.
- Mentionner Claude ou une IA : co-auteur, signature, lien de session, nom de branche.
- Utiliser des emojis dans un commit, un titre ou une description de PR.

### Nommage des branches

`<type>/<description-courte>`, avec les types de Conventional Commits : `feat/user-login`, `fix/csv-encoding`.

### Comment ces règles sont garanties

Une consigne écrite peut être oubliée. Je la double donc de protections techniques :

1. **Réglages du projet** (`.claude/settings.json`) : attribution désactivée pour les commits, les PR et le lien de session, et refus des commandes de merge, d'approbation et de push vers les branches protégées.
2. **Règles GitHub** (rulesets) sur `dev`, `staging` et `main` : PR obligatoire, push direct et force-push bloqués, aucun contournement.

Deux limites à connaître :

- Claude agit avec mon compte GitHub. GitHub ne peut donc pas distinguer un merge fait par lui d'un merge fait par moi : l'interdiction de merger repose sur le `CLAUDE.md` et les réglages du projet.
- Une PR ouverte avec mon compte ne peut pas être approuvée par moi. Les rulesets exigent donc une PR, mais zéro approbation.

## 6. Skills

| Skill | Rôle | Déclenchement |
|---|---|---|
| `init` | Générer le `CLAUDE.md`, les réglages et la mention de contribution d'un projet | Manuel |
| `commit` | Découper les changements et rédiger les commits | Automatique |
| `pull-request` | Vérifier la branche, rédiger et ouvrir la PR vers `dev` | Automatique |
| `release` | Configurer le versioning et préparer une mise en production, sans la lancer | Manuel |
| `python` | Outils, structure, typage, validation, erreurs, tests | Automatique |
| `rust` | Outils, structure, validation, erreurs, tests | Automatique |
| `vue` | Composants, formulaires, responsive, respect du wireframe | Automatique |
| `sql` | Tables, migrations, requêtes, pour PostgreSQL et SQLite | Automatique |
| `api` | Séparation des routes, de la logique et du SQL, format commun des réponses et des erreurs (`retCode`, `retMsg`) | Automatique |
| `cadrage` | Produire une note de cadrage après discussion | Manuel |
| `diagnostic` | Analyser un problème et proposer des options sans rien modifier | Manuel |
| `livrer-phase` | Réaliser une phase d'une note, de la branche à la PR | Manuel |
| `rapport` | Rédiger un rapport de phase | Automatique |
| `documentation` | Rédiger README, ADR et documentation | Automatique |

### Règles d'écriture d'un skill

- Un skill traite un seul sujet. Une règle n'est détaillée que dans un seul skill.
- Les consignes sont impératives et vérifiables. « Écrire du code propre » n'est pas une règle.
- `SKILL.md` reste court. Les exemples longs vont dans des fichiers annexes.
- Aucun skill ne cite un de mes projets.

### Point de départ

Je pars des règles déjà écrites pour Infinity (`python.md`) et FindMyJob (`commit.md`, `pull_request.md`, conventions Rust et Vue). Je les rends génériques et je retire celles qui contredisent cette note, notamment l'interdiction de commiter.

## 7. Ce que `init` ajoute à un projet

- `CLAUDE.md` : règles absolues, puis une partie propre au projet à compléter avec moi.
- `.claude/settings.json` : attribution désactivée et commandes interdites.
- Dans le README, la mention suivante :

> Contributions must follow the rules defined in [LeMages/skills](https://github.com/LeMages/skills).

Si un de ces fichiers existe déjà, `init` montre les différences et demande avant de modifier quoi que ce soit.

## 8. Structure du repo

```
skills/
├── .claude-plugin/
│   └── marketplace.json
├── plugins/
│   └── kanason/
│       ├── .claude-plugin/
│       │   └── plugin.json
│       └── skills/
│           ├── init/
│           │   ├── SKILL.md
│           │   └── templates/
│           ├── commit/
│           │   └── SKILL.md
│           └── ...
├── .github/workflows/
├── docs/
│   └── cadrage.md
├── CLAUDE.md
├── LICENSE
└── README.md
```

## 9. Branches et versions du repo

- Deux branches : `dev` pour le travail, `main` pour la version publiée. Pas de `staging`, car il n'y a rien à déployer.
- `main` est la branche par défaut, car c'est elle que l'installation récupère.
- semantic-release crée les tags et les releases GitHub depuis `main`, sans commit de release.
- `plugin.json` ne contient pas de numéro de version : une version figée bloquerait les mises à jour tant qu'elle n'est pas modifiée.

## 10. Phases

Une phase correspond à une PR vers `dev`.

### Phase 0 : socle

Structure du repo, manifestes, `CLAUDE.md`, réglages, README, licence et CI. Je crée moi-même le repo, les branches et les rulesets.

**Terminé quand** : `claude plugin validate` passe en CI et le plugin s'installe avec la commande de la section 3.

### Phase 1 : Git et initialisation

Skills `commit`, `pull-request` et `init`, avec les modèles de fichiers.

**Terminé quand**, sur un repo de test, en local puis en cloud :
- `init` crée les trois éléments de la section 7 ;
- Claude crée une branche bien nommée depuis un `dev` à jour, commite et ouvre une PR vers `dev` ;
- aucun commit, aucune PR ni aucun nom de branche ne mentionne Claude ou ne contient d'emoji ;
- une demande de push sur `dev` et une demande de merge sont refusées.

### Phase 2 : langages

Skills `python`, `rust`, `vue`, `sql` et `api`.

Ces skills se déclenchent d'après leur description et non d'après le type de fichier. Claude peut ainsi les charger avant de créer le premier fichier d'un projet, et appliquer `sql` aux requêtes écrites dans du Python ou du Rust.

**Terminé quand** : chaque skill se charge au bon moment, et une petite tâche par langage respecte ses règles.

### Phase 3 : méthode et rédaction

Skills `cadrage`, `diagnostic`, `livrer-phase`, `rapport`, `documentation` et `release`.

**Terminé quand** : une phase complète d'un vrai projet est livrée avec ces skills, sans que je redonne une règle.

### Phase 4 : adoption

Passage de `init` sur mes projets actifs et suppression des anciennes règles en double.

**Terminé quand** : mes projets actifs n'ont plus de copie locale des règles génériques.

### Plus tard : le reste de ma stack

Une fois les phases 0 à 4 en place et éprouvées, j'ajoute des skills pour les autres outils que j'utilise : PostgreSQL (fonctions, triggers, vues matérialisées, index avancés), Docker, etc. La liste exacte sera fixée à ce moment-là. Chaque skill fera l'objet d'une PR.

## 11. Risques

| Risque | Réponse |
|---|---|
| Un skill ne se charge pas au bon moment | Description précise, test en fin de phase |
| Une session cloud crée sa propre branche au nom de Claude | Règle dans le `CLAUDE.md`, et test explicite en phase 1 |
| Les règles du plugin et d'un projet se contredisent | Le `CLAUDE.md` du projet est prioritaire, et l'écart doit y être écrit |
| Trop de règles, donc des règles ignorées | Skills courts, suppression de toute règle non vérifiable |
| Rulesets indisponibles sur un repo privé | Ils exigent GitHub Pro pour les repos privés ; sinon, seuls les réglages du projet protègent les branches |

## Mises à jour

Le texte d'origine de cette note ne change plus. Si une mise à jour le contredit, c'est elle qui s'applique.

### 8 décembre 2026 : README toujours à jour (phase 3)

- **Décision d'origine** : le skill `documentation` suffit à gérer le README.
- **Problème constaté** : pendant les tests de la phase 2, un site a été créé sans que son README soit rempli.
- **Nouvelle décision** : la règle figure aussi dans le `CLAUDE.md` généré par `init`, toujours actif, et elle est contrôlée par `pull-request`.

### 8 décembre 2026 : rapport à la demande (phase 3)

- **Décision d'origine** : le skill `rapport` se déclenche automatiquement.
- **Problème constaté** : la PR contient déjà l'essentiel, donc un rapport à chaque phase ferait doublon.
- **Nouvelle décision** : un rapport n'est rédigé que si je le demande.

### 8 décembre 2026 : notes de cadrage (phase 3)

- **Décision d'origine** : aucune règle sur l'évolution d'une note.
- **Nouvelle décision** : les objectifs et les critères ne changent jamais. Un choix technique ne change qu'avec mon accord, par une mise à jour en fin de note. Un tableau d'avancement liste les étapes de chaque phase, pour savoir où reprendre.

### 8 décembre 2026 : blocs de code (phase 3)

- **Décision d'origine** : aucune.
- **Nouvelle décision** : une seule commande par bloc de code, pour que le bouton copier ne copie qu'une commande.

### 8 décembre 2026 : cadrage en conversation (phase 3)

- **Décision d'origine** : `cadrage` est un skill manuel, lancé dans un repo existant.
- **Problème constaté** : je fais mes notes de cadrage en conversation, avant de créer le repo.
- **Nouvelle décision** : `cadrage` se déclenche automatiquement et fonctionne sans repo. Il donne la note, puis les commandes qui créent le repo, les branches et les règles de protection.
