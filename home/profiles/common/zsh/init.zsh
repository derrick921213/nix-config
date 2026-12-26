HISTSIZE=10000
SAVEHIST=10000
setopt share_history
setopt prompt_subst
unsetopt prompt_cr prompt_sp
bindkey -e
compdef ll=eza la=eza lt=eza ls=eza

zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}' 'r:|[._-]=* r:|=*' 'l:|=* r:|=*'
zstyle ':completion:*' menu yes select

export DIRENV_LOG_FORMAT=""
case $TERM in
  iterm            |\
  linux-truecolor  |\
  screen-truecolor |\
  tmux-truecolor   |\
  xterm-truecolor  ) export COLORTERM=truecolor ;;
esac

# ---------- prompt ----------
nix_prompt_segment() {
  if [[ -n "${IN_NIX_SHELL-}" || -n "${NIX_SHELL-}" ]]; then
    if [[ -n "${name-}" ]]; then
      echo "%{$fg[cyan]%}❄ ${name}%{$reset_color%} "
    else
      echo "%{$fg[cyan]%}❄ nix%{$reset_color%} "
    fi
  fi
}
if [[ "$ZSH_THEME" == "ys" ]]; then
  PROMPT='$(nix_prompt_segment)'"$PROMPT"
fi

if (( $+commands[mise] )); then
  eval "$(mise activate zsh)"
  show_mise_prompt() {
    [[ -n "$(mise current 2>/dev/null)" ]] && echo " %F{cyan}[Mise]%f"
  }
  if [[ "$PROMPT" != *show_mise_prompt* ]]; then
    PROMPT="${PROMPT/
/ \$(show_mise_prompt)
}"
  fi
fi

# ---------- functions ----------
mygitcommand() {
  local repo="$1"
  git remote add origin $(gh repo view "$repo" --json sshUrl --jq .sshUrl)
}

git_fetch_all_branches() {
  if ! git rev-parse --is-inside-work-tree > /dev/null 2>&1; then
    echo "Error: Not a Git repository. Please run this command inside a Git repository."
    return 1
  fi
  for branch in $(git branch -r | grep -v '\->'); do
    local branch_name="${branch#origin/}"
    if git show-ref --quiet --heads "refs/heads/$branch_name"; then
      echo "Branch '$branch_name' already exists locally. Skipping..."
      continue
    fi
    echo "Creating local branch '$branch_name' to track '$branch'..."
    git branch --track "$branch_name" "$branch" || true
  done
  echo "All remote branches have been fetched and local branches created."
}

# Esc Esc: prefix the current (or previous) command with sudo.
sudo-command-line() {
  [[ -z $BUFFER ]] && zle up-history
  [[ $BUFFER != sudo\ * ]] && BUFFER="sudo $BUFFER"
  zle end-of-line
}
zle -N sudo-command-line
bindkey "\e\e" sudo-command-line

# Switch to the account named by `git config github.account` first.
gh() {
  if command -v git &>/dev/null && git rev-parse --is-inside-work-tree &>/dev/null; then
    local target_account active_account
    target_account=$(git config github.account 2>/dev/null)
    if [[ -n "$target_account" ]]; then
      active_account=$(command gh auth status --active --json hosts -q '.hosts["github.com"][0].login' 2>/dev/null)
      if [[ "$target_account" != "$active_account" ]]; then
        command gh auth switch --user "$target_account" &>/dev/null
      fi
    fi
  fi
  command gh "$@"
}

# Use the login named by `git config forgejo.login`.
tea() {
  local target_login
  if command -v git &>/dev/null && git rev-parse --is-inside-work-tree &>/dev/null; then
    target_login=$(git config forgejo.login 2>/dev/null)
  fi
  if [[ -n "$target_login" ]]; then
    TEA_LOGIN="$target_login" command tea "$@"
  else
    command tea "$@"
  fi
}

# ---------- completions ----------
(( $+commands[just] )) && eval "$(just --completions zsh)"
if (( $+commands[tofu] )); then
  autoload -U +X bashcompinit && bashcompinit
  complete -o nospace -C "$commands[tofu]" tofu
fi
