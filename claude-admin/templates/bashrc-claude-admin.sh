# >>> claude-admin >>>
# Instance Claude Code dédiée à l'administration du poste (starter pack claude-admin).
# Sous-shell : le cd et la variable ne fuient pas dans le terminal ; fonction et non alias : les
# arguments passent (claude-admin --resume). Le unset évite qu'une clé API exportée ailleurs
# bascule la facturation.
claude-admin() (
  cd "__WORKDIR__" &&
  unset ANTHROPIC_API_KEY ANTHROPIC_BASE_URL ANTHROPIC_CUSTOM_HEADERS &&
  CLAUDE_CONFIG_DIR="$HOME/.claude-admin" "__CLAUDE_BIN__" "$@"
)
# <<< claude-admin <<<
