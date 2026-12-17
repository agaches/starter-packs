# Prompt de premier lancement (Linux)

À coller dans `claude-admin`, après la première connexion. Sur macOS : [`PROMPT-PREMIER-LANCEMENT-MACOS.md`](PROMPT-PREMIER-LANCEMENT-MACOS.md). Les points 1, 2 et 6 et la première phrase du point 7 sont communs aux deux versions : reporter toute modification dans l'autre.

---

```text
Premier lancement de cette instance. Lecture seule sauf le journal et le CLAUDE.md.

1. Confirme que tu tournes bien sur ~/.claude-admin : echo "$CLAUDE_CONFIG_DIR" et pwd.
   Si la variable est vide ou si pwd est le home, arrête-toi : la fonction claude-admin n'a
   pas été utilisée.
2. Relis ~/.claude-admin/CLAUDE.md et dis-moi en trois lignes ce que tu feras et refuseras.
3. Pour chaque dépôt apt tiers de l'inventaire : la clé qui le signe (signed-by), son
   empreinte (gpg --show-keys <fichier>), et si cette empreinte est publiée par le projet.
   Complète la section « Dépôts apt tiers configurés » du CLAUDE.md avec ces empreintes.
4. Signale les dépôts qui visent une autre distribution que celle du poste (exemple :
   paquets Debian sur une base Ubuntu) : ils bloquent des mises à jour sans erreur claire.
   Ne corrige rien, propose.
5. Liste les outils installés hors gestionnaire de paquets (binaires dans /usr/local/bin,
   ~/.local/bin, dossiers dans ~/ ou /opt), avec leur version et leur mode de mise à jour.
   Ajoute-les au CLAUDE.md, section « Outils hors gestionnaire de paquets ».
6. Consigne ces relevés dans journal.md (lecture seule : pas de retour arrière à écrire).
7. Propose, sans l'écrire, un script ~/admin/check-updates.sh en lecture seule qui compare
   l'installé à l'amont pour ce que tu as trouvé, et qui refuse de tourner en root.
```
