# claude-admin sur macOS

Écarts à appliquer à `PROMPT-INSTALL.md` et `PROMPT-PREMIER-LANCEMENT.md`. Les modèles de `templates/` restent écrits pour Debian/Ubuntu : l'adaptation se fait sur les copies, dans `~/.claude-admin`.

Testé sur macOS 27.2 (arm64), zsh, Homebrew, Claude Code 2.1.348 : installation, chargement de la fonction, `--version`, premier lancement interactif (sans le point 4 ci-dessous).

## Installation

| Étape | Linux | macOS |
|---|---|---|
| 0. Système | `/etc/os-release` | `sw_vers ; uname -r ; uname -m` |
| 0. Droits | | `dseditgroup -o checkmember -m "$(id -un)" admin` : hors du groupe `admin`, `sudo` est normalement refusé |
| 2. Settings | `settings.json` | copié tel quel (voir « Permissions ») |
| 3. Inventaire | apt, dpkg, flatpak, snap | `brew --version`, `brew --prefix`, `brew tap`, `brew list --formula`, `brew list --cask`, `xcode-select -p`, `softwareupdate` |
| 3. Outils absents | `command -v` | recouper avec `brew list --formula` : une formule installée mais non liée est hors PATH, pas absente |
| 3. pip bloqué | `/usr/lib/python3*/EXTERNALLY-MANAGED` | même fichier, dans la stdlib du python3 de Homebrew (commande ci-dessous) |
| 4. `__DEPOTS_APT__` | Fichier, URL, Suite | Tap, URL, Branche ; section renommée « Taps Homebrew tiers configurés » |
| 6. Fonction | `~/.bashrc` | `~/.zshrc` (même contenu, la syntaxe est valide en zsh) ; copie `~/.zshrc.bak-<horodatage>` |
| 7. Vérification | `bash -ic 'type claude-admin'` | `zsh -ic 'type claude-admin'` |
| 8. Retour arrière | restaurer `~/.bashrc` | restaurer `~/.zshrc` |

La règle « n'écrase rien » vaut aussi pour `~/.zshrc` : s'arrêter si le marqueur `# >>> claude-admin >>>` y est déjà.

```sh
# pip global bloqué ?
python3 -c 'import sysconfig,os; p=os.path.join(sysconfig.get_path("stdlib"),"EXTERNALLY-MANAGED"); print(p, os.path.exists(p))'
# URL d'un tap
git -C "$(brew --repository <tap>)" remote get-url origin
```

## Adapter `~/.claude-admin/CLAUDE.md`

| Passage | Remplacer par |
|---|---|
| Gestionnaires couverts | Homebrew, cargo/rustup, npm, python3/pip, softwareupdate, launchd |
| `apt-get remove` / `autoremove` | `brew uninstall` / `autoremove` / `cleanup` (`--dry-run` pour les deux derniers) |
| Exemple `sudo apt-get install` | `sudo softwareupdate --install <label>` ; ajouter « jamais de `sudo brew` » |
| Sources officielles | homebrew/core, homebrew/cask, crates.io, npmjs, PyPI, Apple ; un tap tiers est une source non officielle |
| `.deb` téléchargé | `.pkg` ou `.dmg` téléchargé |
| Destination des écrits | `/opt/homebrew`, `/usr/local`, `~/.local` |
| Persistance | cron, LaunchAgent, LaunchDaemon, `.zshrc`/`.zprofile`, élément d'ouverture de session |
| `add-apt-repository`, clé GPG | `brew tap` |
| Ordre de préférence | homebrew/core ou homebrew/cask > tap officiel de l'éditeur > binaire avec checksum > script audité |

## Permissions

- Règles apt, dpkg, snap, flatpak, systemctl et journalctl : sans objet, sans danger.
- `brew` n'est pas en `allow`. Ajouts possibles, limités à la lecture (non testés) : `Bash(brew list:*)`, `Bash(brew info:*)`, `Bash(brew outdated:*)`.
- Pas de `Bash(brew:*)` : il autoriserait `brew tap` et l'installation depuis un tap tiers sans audit.
- `/etc` est un lien vers `/private/etc` : par prudence, doubler les deux refus avec `Edit(//private/etc/sudoers)` et `Edit(//private/etc/sudoers.d/**)` (non testé).

## Premier lancement

Remplacer les points 3, 4 et 5 de `PROMPT-PREMIER-LANCEMENT.md`, propres à Linux, par :

```text
3. Pour chaque tap Homebrew tiers de l'inventaire : est-ce le tap officiel du projet, quelles
   formules ou casks installés en viennent, date du dernier commit (lue sur GitHub : le clone
   local peut être en retard, ou vide), et tap ou formule approuvés ou non dans
   ~/.homebrew/trust.json. Complète la section « Taps Homebrew tiers configurés » du CLAUDE.md.
4. Signale les taps inutilisés, abandonnés ou non approuvés. Ne corrige rien, propose.
5. Liste les outils installés hors gestionnaire de paquets (binaires dans /usr/local/bin,
   ~/.local/bin, ~/.cargo/bin, dossiers dans ~/ ou /opt sauf /opt/homebrew, applications de
   /Applications et ~/Applications sans cask), avec leur version et leur mode de mise à jour.
   Signale à part les outils de gestion d'entreprise (MDM, VPN, antivirus) : ne pas y toucher.
   Ajoute-les au CLAUDE.md, section « Outils hors gestionnaire de paquets ».
```

## Pièges possibles

À ne noter dans l'inventaire que s'ils sont constatés.

- `cargo` hors PATH avec le rustup de Homebrew : il est dans `$(brew --prefix rustup)/bin`.
- Liens de `~/.cargo/bin` cassés s'ils visent un `rustup-init` que Homebrew ne fournit plus.
- Deux `python3` : Homebrew et `/usr/bin/python3` (Command Line Tools), où pip n'est pas forcément bloqué.
- Même chemin répété par `type -a` : doublon dans le PATH, pas une seconde installation.
- Tap non approuvé : brew refuse de charger la formule (`Refusing to load formula … from untrusted tap`), et `brew outdated` sans argument l'omet sans erreur. Interroger chaque formule par son nom complet. N'approuver (`brew trust --formula <tap>/<formule>`) qu'après audit, et la formule plutôt que le tap entier.
- Même nom, autre logiciel : le cask `orca` de homebrew/cask n'est pas `stablyai/orca/orca`. Utiliser le nom complet `<tap>/<nom>`.
- Version d'un cask dans un script : `brew list --cask --versions <nom>` ; sans `--cask`, la sortie peut être vide.
