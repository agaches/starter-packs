# claude-admin

Une seconde instance Claude Code, dédiée à l'installation et à la mise à jour du poste : ses propres permissions, ses consignes, son journal, sa mémoire.

## Pourquoi

- L'agent qui code a de mauvais réflexes en administration : `curl … | sh`, logs résumés, `sudo` « pour aller plus vite ».
- Sur un repo, `git` rattrape l'erreur ; sur `/usr`, `/etc` ou `~/.cargo`, non.
- Même exécutable, autre `CLAUDE_CONFIG_DIR` : pas de second binaire, pas de conteneur.
- Ce que l'instance apporte :
  - permissions taillées : gestionnaires de paquets autorisés, destruction et élévation refusées, `sudo cargo/rustup/uv` refusés ;
  - règles écrites : commande annoncée, une opération par étape, vérification de version, sortie brute ;
  - audit obligatoire de toute source non officielle (grille dans `templates/CLAUDE.md`) ;
  - journal : chaque changement avec sa commande de retour arrière ;
  - inventaire du poste et de ses pièges, relevé par l'agent lui-même.

## Contenu

| Fichier | Rôle |
|---|---|
| `PROMPT-INSTALL.md` | Prompt à coller dans `claude` : vérifie, relève l'inventaire, crée l'instance |
| `PROMPT-PREMIER-LANCEMENT-LINUX.md` | Prompt à coller dans `claude-admin` sur Linux : contrôle, dépôts apt et empreintes, outils hors gestionnaire |
| `PROMPT-PREMIER-LANCEMENT-MACOS.md` | Même prompt pour macOS : contrôle, taps Homebrew, outils hors gestionnaire |
| `MACOS.md` | Écarts à appliquer sur macOS (zsh, Homebrew) |
| `templates/CLAUDE.md` | Rôle, règles d'exécution, grille d'audit, pièges ; inventaire à compléter (marqueurs `__…__`) |
| `templates/settings.json` | Permissions : 31 autorisations, 15 refus, mode `auto`, aucun hook |
| `templates/bashrc-claude-admin.sh` | Fonction de lancement `claude-admin` (marqueurs `__WORKDIR__`, `__CLAUDE_BIN__`) |
| `templates/journal.md` | En-tête et format d'entrée du journal |

## Prérequis

- Linux famille Debian/Ubuntu (Ubuntu, Debian, Linux Mint) ; bash
- macOS : possible avec les adaptations de [`MACOS.md`](MACOS.md) ; zsh, Homebrew
- Claude Code ≥ 2.1.335, installation native de préférence (`~/.local/bin/claude`)
- `python3` (validation du JSON), `git`

## Installation automatique

```sh
git clone https://github.com/agaches/starter-packs.git
cd starter-packs/claude-admin
claude
```

- Coller le bloc de `PROMPT-INSTALL.md`.
- Claude vérifie le poste, pose deux questions (dossier de travail, binaire), relève l'inventaire, crée `~/.claude-admin` et ajoute la fonction à `~/.bashrc` (copie horodatée avant).
- Aucun `sudo`, rien d'écrasé : s'arrête si `~/.claude-admin` existe déjà.
- Puis : nouveau terminal, `claude-admin`, connexion, coller `PROMPT-PREMIER-LANCEMENT-LINUX.md` (ou `PROMPT-PREMIER-LANCEMENT-MACOS.md` sur macOS).

## Installation manuelle

```sh
mkdir -p ~/.claude-admin ~/admin-workdir/.claude
cp templates/settings.json templates/CLAUDE.md templates/journal.md ~/.claude-admin/
cp ~/.bashrc ~/.bashrc.bak-$(date +%Y%m%d-%H%M%S)
sed -e "s|__WORKDIR__|$HOME/admin-workdir|" -e "s|__CLAUDE_BIN__|$HOME/.local/bin/claude|" \
  templates/bashrc-claude-admin.sh >> ~/.bashrc
```

- Remplacer à la main les marqueurs `__…__` de `~/.claude-admin/CLAUDE.md`, ou les faire remplir par `claude-admin` au premier lancement.

## Personnaliser

- `settings.json` :
  - ajouter les gestionnaires du poste (`pipx`, `pnpm`…) à `allow` ;
  - chemins absolus : deux barres obliques, `Edit(//etc/…)` ; une seule = relatif au fichier de settings, règle inopérante ;
  - les motifs sont des préfixes : `sudo -E cargo` échappe à `Bash(sudo cargo:*)` ;
  - aucun `sudo` en `allow` : inutile avec mot de passe (l'agent n'a pas de terminal pour le saisir), dangereux sans (`NOPASSWD` : `sudo apt-get`, `dpkg`, `systemctl` passeraient sans validation). L'agent prépare la commande, l'utilisateur la lance ;
  - les `sudo` de `deny` visent le cas `NOPASSWD`. Un mot de passe tapé dans ton terminal ne sert pas à l'agent (`timestamp_type=tty` par défaut sur Ubuntu/Mint), sauf `timestamp_type=global` ou `!tty_tickets` dans sudoers ;
  - `deny` sur `sudo` ne ferme pas les autres voies vers root : `su`, `pkexec` (polkit peut ouvrir une fenêtre de mot de passe), `doas`. Le template les refuse aussi ;
  - ni `npx` ni `uvx` en `allow` : exécutent un paquet arbitraire sans l'audit des sources non officielles ;
  - séparation stricte : ajouter `Edit(//chemin/des/depots/**)` à `deny` ;
  - `defaultMode` : remplacer `auto` par `default` si la version de Claude Code ne propose pas ce mode.
- `CLAUDE.md` : ajouter une section par outil délicat, ou une liste de docs de référence (`docs/<outil>.md`).

## Pièges

- `CLAUDE_CONFIG_DIR` ne change pas le dossier courant : lancée depuis le home, l'instance lit `~/.claude/` comme config de projet (CLAUDE.md, settings, hooks). D'où le `cd` de la fonction.
- Plugins résolus depuis le config dir, mais un `enabledPlugins` de projet est lu quand même → `Unknown skill`.
- Instance principale depuis claude-admin : `env -u CLAUDE_CONFIG_DIR claude …`, jamais `CLAUDE_CONFIG_DIR=~/.claude` (fichier d'état parasite).
- Connexion propre à chaque config dir : `.credentials.json` ne se copie pas.

## Désinstaller

```sh
cp ~/.bashrc.bak-<horodatage> ~/.bashrc   # ou supprimer le bloc « # >>> claude-admin >>> »
rm -rf ~/.claude-admin
rmdir ~/admin-workdir/.claude ~/admin-workdir 2>/dev/null
```
