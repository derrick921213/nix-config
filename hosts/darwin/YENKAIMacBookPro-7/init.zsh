# Toolchains installed outside Nix on this machine. Runs before the shared
# init.zsh, which needs mise and friends on PATH.
export MACOSX_DEPLOYMENT_TARGET="26.2"
export WASMTIME_HOME="$HOME/.wasmtime"
export BUN_INSTALL="$HOME/.bun"
export PNPM_HOME="$HOME/Library/pnpm"
export PATH="$HOME/.local/bin:$PNPM_HOME/bin:$BUN_INSTALL/bin:$WASMTIME_HOME/bin:${KREW_ROOT:-$HOME/.krew}/bin:$PATH:$HOME/.kiri/bin:/opt/homebrew/opt/zplug/bin"

[[ -s /opt/homebrew/opt/nvm/nvm.sh ]] && source /opt/homebrew/opt/nvm/nvm.sh
[[ -s /opt/homebrew/opt/nvm/etc/bash_completion.d/nvm ]] && source /opt/homebrew/opt/nvm/etc/bash_completion.d/nvm
[[ -r /opt/homebrew/etc/profile.d/bash_completion.sh ]] && source /opt/homebrew/etc/profile.d/bash_completion.sh
[[ -s "$HOME/.bun/_bun" ]] && source "$HOME/.bun/_bun"
[[ -r "$HOME/.turso/env" ]] && source "$HOME/.turso/env"

[[ -n "$JAVA_21_HOME" ]] && export JAVA_HOME=$JAVA_21_HOME
