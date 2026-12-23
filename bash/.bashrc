# Machine-local secrets/overrides (not tracked in source control)
[[ -f ~/.bashrc.local ]] && source ~/.bashrc.local

# Shared config (path is relative to this file)
source "$(dirname "${BASH_SOURCE[0]}")/../shell/common.sh"
