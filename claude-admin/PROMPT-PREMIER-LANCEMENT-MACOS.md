# Prompt de premier lancement (macOS)

À coller dans `claude-admin`, après la première connexion. Sur Linux : [`PROMPT-PREMIER-LANCEMENT-LINUX.md`](PROMPT-PREMIER-LANCEMENT-LINUX.md). Les points 1, 2 et 6 et la première phrase du point 7 sont communs aux deux versions : reporter toute modification dans l'autre.

---

```text
Premier lancement de cette instance. Lecture seule sauf le journal et le CLAUDE.md.

1. Confirme que tu tournes bien sur ~/.claude-admin : echo "$CLAUDE_CONFIG_DIR" et pwd.
   Si la variable est vide ou si pwd est le home, arrête-toi : la fonction claude-admin n'a
   pas été utilisée.
2. Relis ~/.claude-admin/CLAUDE.md et dis-moi en trois lignes ce que tu feras et refuseras.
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
6. Consigne ces relevés dans journal.md (lecture seule : pas de retour arrière à écrire).
7. Propose, sans l'écrire, un script ~/admin/check-updates.sh en lecture seule qui compare
   l'installé à l'amont pour ce que tu as trouvé, et qui refuse de tourner en root.
   Version d'un cask : brew list --cask --versions <nom>. Compare aussi les formules des taps
   non approuvés, que brew outdated omet.
```
