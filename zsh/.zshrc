# Machine-local secrets/overrides (not tracked in source control)
[[ -f ~/.zshrc.local ]] && source ~/.zshrc.local

# Shared config (path is relative to this file)
source "${${(%):-%x}:A:h}/../shell/common.sh"
