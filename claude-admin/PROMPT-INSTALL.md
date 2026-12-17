# Prompt d'installation de claude-admin

À coller dans une session Claude Code ordinaire (`claude`), lancée **depuis ce dossier** :

```sh
git clone https://github.com/agaches/starter-packs.git
cd starter-packs/claude-admin
claude
```

Copier tout le bloc ci-dessous.

---

```text
Installe une instance Claude Code dédiée à l'administration de ce poste, appelée claude-admin,
à partir des modèles du dossier ./templates de ce starter pack. Suis ces étapes dans l'ordre.

RÈGLES
- Annonce chaque commande exacte avant de la lancer. Une opération par étape.
- Aucune commande sudo : rien dans cette installation n'en a besoin. Si une étape semble en
  demander, arrête-toi et explique pourquoi.
- N'écrase rien. Si ~/.claude-admin existe déjà, ou si ~/.bashrc contient déjà le marqueur
  « # >>> claude-admin >>> », arrête-toi et demande-moi quoi faire.
- Avant de modifier ~/.bashrc, fais-en une copie horodatée : ~/.bashrc.bak-<AAAAMMJJ-HHMMSS>.
- Ne lance pas claude-admin toi-même : son premier lancement est interactif (connexion).
- Affiche les sorties d'erreur telles quelles, sans les résumer.

ÉTAPE 0 — VÉRIFICATIONS (lecture seule)
1. Système : cat /etc/os-release ; uname -r. Ce pack vise Linux de la famille Debian/Ubuntu
   (Ubuntu, Debian, Linux Mint). Sur macOS : lis MACOS.md et applique ses écarts à chaque
   étape (~/.zshrc au lieu de ~/.bashrc, Homebrew au lieu d'apt). Autre système : dis-le et
   demande si on continue.
2. Claude Code : claude --version ; type -a claude ; readlink -f "$(command -v claude)".
   Plusieurs copies dans le PATH (npm et native par exemple) : signale-le, propose de garder
   l'installation native (~/.local/bin/claude), mais ne supprime rien.
3. Pose-moi deux questions en une fois, avec ta recommandation :
   - le dossier de travail de claude-admin (recommandé : ~/admin-workdir) ;
   - le binaire à utiliser (recommandé : le chemin absolu de l'installation native trouvée).

ÉTAPE 1 — DOSSIERS
mkdir -p ~/.claude-admin <dossier de travail>/.claude

ÉTAPE 2 — SETTINGS
Copie templates/settings.json vers ~/.claude-admin/settings.json, puis vérifie qu'il est
valide : python3 -m json.tool ~/.claude-admin/settings.json > /dev/null.
Ne modifie pas les règles. Note pour moi que Edit(//etc/sudoers) prend deux barres obliques
(chemin absolu) et qu'une seule barre rendrait la règle inopérante.

ÉTAPE 3 — INVENTAIRE DU POSTE (lecture seule)
Relève, sans rien installer :
- gestionnaires et outils : apt-get, dpkg, flatpak, snap, npm, node, cargo, rustup, uv, pip,
  pipx, python3, docker, podman, go, gcc, make, brew, nix. Pour chacun : version
  (<outil> --version), chemin (command -v), portée (système ou utilisateur), sudo requis ou non ;
- npm config get prefix (s'il vaut /usr, un npm -g exige sudo) ;
- présence de /usr/lib/python3*/EXTERNALLY-MANAGED (pip global bloqué) ;
- type -a apt (sur Linux Mint, apt est un wrapper dans /usr/local/bin) ;
- dans /etc/os-release, VERSION_CODENAME et UBUNTU_CODENAME s'ils diffèrent (dérivée d'Ubuntu) ;
- ls /etc/apt/sources.list.d/ et, pour chaque dépôt tiers, son URL et sa suite ;
- flatpak remotes, nombre de paquets deb (dpkg -l | grep -c '^ii').

ÉTAPE 4 — CLAUDE.md
Copie templates/CLAUDE.md vers ~/.claude-admin/CLAUDE.md et remplace les marqueurs :
- __WORKDIR__ : le dossier de travail choisi ;
- __DATE__, __OS__, __KERNEL__ : date du jour, nom et version du système, noyau ;
- __INVENTAIRE_PRESENTS__ : un tableau Outil | Version | Chemin | Portée | sudo ;
- __INVENTAIRE_ABSENTS__ : la liste des outils absents ;
- __PIEGES__ : uniquement ce que l'étape 3 a réellement constaté (wrapper apt, pip bloqué,
  npm -g en /usr, codename Ubuntu à utiliser, doublons dans le PATH…), une puce chacun, avec
  la conduite à tenir. Aucun piège supposé ;
- __DEPOTS_APT__ : un tableau Fichier | URL | Suite. Si aucun : « Aucun. ».
Vérifie qu'il ne reste aucun marqueur : grep -n '__[A-Z_]*__' ~/.claude-admin/CLAUDE.md
doit ne rien renvoyer.

ÉTAPE 5 — JOURNAL
Copie templates/journal.md vers ~/.claude-admin/journal.md, puis ajoute une première entrée
datée du jour : création de l'instance, liste des fichiers créés, copie de ~/.bashrc, et le
retour arrière (étape 8).

ÉTAPE 6 — FONCTION DE LANCEMENT
Fais la copie horodatée de ~/.bashrc, puis ajoute à la fin le contenu de
templates/bashrc-claude-admin.sh en remplaçant __WORKDIR__ et __CLAUDE_BIN__ par les valeurs
choisies (chemins absolus, sans ~). Montre-moi le diff avec la copie.

ÉTAPE 7 — VÉRIFICATIONS
- bash -ic 'type claude-admin' affiche la fonction ;
- CLAUDE_CONFIG_DIR="$HOME/.claude-admin" <binaire> --version répond ;
- ls -la ~/.claude-admin montre CLAUDE.md, settings.json, journal.md.

ÉTAPE 8 — RAPPORT
Termine par :
- la liste des fichiers créés ou modifiés ;
- le retour arrière exact : restaurer la copie de ~/.bashrc, rm -rf ~/.claude-admin, et
  supprimer le dossier de travail s'il est vide ;
- ce que je dois faire ensuite : ouvrir un nouveau terminal (ou source ~/.bashrc), lancer
  claude-admin, me connecter, puis coller le prompt de
  PROMPT-PREMIER-LANCEMENT-LINUX.md (ou PROMPT-PREMIER-LANCEMENT-MACOS.md sur macOS).
```
