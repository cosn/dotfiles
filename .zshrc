# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

export ZSH="$HOME/.oh-my-zsh"

# Set name of the theme to load --- if set to "random", it will
# load a random theme each time oh-my-zsh is loaded, in which case,
# to know which specific one was loaded, run: echo $RANDOM_THEME
# See https://github.com/ohmyzsh/ohmyzsh/wiki/Themes
#ZSH_THEME="cos"

# Set list of themes to pick from when loading at random
# Setting this variable when ZSH_THEME=random will cause zsh to load
# a theme from this variable instead of looking in $ZSH/themes/
# If set to an empty array, this variable will have no effect.
# ZSH_THEME_RANDOM_CANDIDATES=( "robbyrussell" "agnoster" )

# Uncomment the following line to use case-sensitive completion.
# CASE_SENSITIVE="true"

# Uncomment the following line to use hyphen-insensitive completion.
# Case-sensitive completion must be off. _ and - will be interchangeable.
# HYPHEN_INSENSITIVE="true"

# zstyle ':omz:update' mode disabled  # disable automatic updates
zstyle ":omz:update" mode auto      # update automatically without asking
# zstyle ':omz:update' mode reminder  # just remind me to update when it's time

# Uncomment the following line to change how often to auto-update (in days).
# zstyle ':omz:update' frequency 13

# Uncomment the following line if pasting URLs and other text is messed up.
# DISABLE_MAGIC_FUNCTIONS="true"

# Uncomment the following line to disable colors in ls.
# DISABLE_LS_COLORS="true"

# Uncomment the following line to disable auto-setting terminal title.
# DISABLE_AUTO_TITLE="true"

# Uncomment the following line to enable command auto-correction.
# ENABLE_CORRECTION="true"

# Uncomment the following line to display red dots whilst waiting for completion.
# You can also set it to another string to have that shown instead of the default red dots.
# e.g. COMPLETION_WAITING_DOTS="%F{yellow}waiting...%f"
# Caution: this setting can cause issues with multiline prompts in zsh < 5.7.1 (see #5765)
# COMPLETION_WAITING_DOTS="true"

# Uncomment the following line if you want to disable marking untracked files
# under VCS as dirty. This makes repository status check for large repositories
# much, much faster.
# DISABLE_UNTRACKED_FILES_DIRTY="true"

# Uncomment the following line if you want to change the command execution time
# stamp shown in the history command output.
# You can set one of the optional three formats:
# "mm/dd/yyyy"|"dd.mm.yyyy"|"yyyy-mm-dd"
# or set a custom format using the strftime function format specifications,
# see 'man strftime' for details.
# HIST_STAMPS="mm/dd/yyyy"

# Would you like to use another custom folder than $ZSH/custom?
# ZSH_CUSTOM=/path/to/new-custom-folder

# VI_MODE_SET_CURSOR=true

# Standard plugins can be found in $ZSH/plugins/
# Custom plugins may be added to $ZSH_CUSTOM/plugins/
# Example format: plugins=(rails git textmate ruby lighthouse)
# Add wisely, as too many plugins slow down shell startup.


path=("/opt/homebrew/bin" $path)

# Cache brew prefix for performance (avoid repeated slow calls)
HOMEBREW_PREFIX="${HOMEBREW_PREFIX:-$(brew --prefix)}"

plugins=(
  aliases
  asdf
  bazel
  colored-man-pages
  colorize
  command-not-found
  copyfile
  cp
  docker
  direnv
  encode64
  extract
  genpass
  gh
  golang
  jsontools
  node
  per-directory-history
  python
  rsync
  safe-paste
  themes
  urltools
  yarn
)

if [[ $OSTYPE == linux* ]]; then
  plugins+=(
    aws
    mosh
    postgres
    screen
    ubuntu
)
elif [[ $OSTYPE == darwin* ]]; then
  plugins+=(
    1password
    brew
    macos
    vscode
)
  export HOMEBREW_NO_ANALYTICS=1
  export HOMEBREW_NO_AUTO_UPDATE=1
  export ZSH_DOTENV_FILE=.env.local

  ulimit -n 65536
fi

source "$ZSH/oh-my-zsh.sh"

# User configuration

# export MANPATH="/usr/local/man:$MANPATH"

# You may need to manually set your language environment
# export LANG=en_US.UTF-8

# Preferred editor for local and remote sessions
# if [[ -n $SSH_CONNECTION ]]; then
#   export EDITOR='vim'
# else
#   export EDITOR='mvim'
# fi

# Compilation flags
# export ARCHFLAGS="-arch x86_64"

if [[ $OSTYPE == linux* ]]; then
  export EDITOR="vim"
  export VISUAL="vim"
elif [[ $OSTYPE == darwin* ]]; then
  export EDITOR="nvim"
  export VISUAL="nvim"
  export BAT_THEME="ansi"

  if [[ "$CLAUDECODE" != "1" ]]; then
    eval "$(zoxide init --cmd cd zsh)"
  fi

  eval "$($(brew --prefix)/bin/zsh-patina activate)"

  # Lazy load thefuck (slow to initialize)
  ffs() {
    unfunction ffs
    eval "$(thefuck --alias ffs)"
    ffs "$@"
  }

 if [ -d "/opt/homebrew/opt/fnm/bin" ]; then
   eval "$(fnm env --use-on-cd --shell zsh)"
 fi

  path=("/opt/homebrew/opt/gnu-which/libexec/gnubin" $path)
  path=("/opt/homebrew/opt/make/libexec/gnubin" $path)
  path=("/opt/homebrew/opt/postgresql@15/bin" $path)
  path=("/opt/homebrew/opt/rustup/bin" $path)
  path=("$HOME/.cargo/bin" $path)
  path=("$HOME/bin" $path)
  path=("$HOME/.local/bin" $path)
fi

# sources
[[ -s "$HOMEBREW_PREFIX/share/zsh-syntax-highlighting" ]] && source "$HOMEBREW_PREFIX/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh"
[[ -s "$HOMEBREW_PREFIX/share/zsh-autosuggestions" ]] && source "$HOMEBREW_PREFIX/share/zsh-autosuggestions/zsh-autosuggestions.zsh"
[[ -s "$HOME/.config/op/plugins.sh" ]] && source "$HOME/.config/op/plugins.sh"
[[ -s "$HOME/.keys" ]] && source "$HOME/.keys"

# completion
if type brew &>/dev/null; then
    fpath=($fpath ~/.zsh/completion)
    fpath=($HOMEBREW_PREFIX/share/zsh-completions $fpath)

    # Enable completion caching for better performance
    [[ -d "$HOME/.zsh/cache" ]] || mkdir -p "$HOME/.zsh/cache"
    zstyle ':completion:*' use-cache on
    zstyle ':completion:*' cache-path "$HOME/.zsh/cache"

    autoload -Uz compinit
    compinit
  fi

# golang
path=("/usr/local/go/bin" $path)

# pnpm
export PNPM_HOME="$HOME/Library/pnpm"
path+="$PNPM_HOME"
(( $+commands[pnpm] )) && source <(pnpm completion zsh)

# home assistant
[[ -s "$HOMEBREW_PREFIX/bin/hass-cli" ]] && source <(_HASS_CLI_COMPLETE=zsh_source hass-cli)

# p10k
[[ -s "$HOMEBREW_PREFIX/share/powerlevel10k/powerlevel10k.zsh-theme" ]] && source "$HOMEBREW_PREFIX/share/powerlevel10k/powerlevel10k.zsh-theme"
[[ -s "$HOME/.p10k.zsh" ]] && source "$HOME/.p10k.zsh"

# git town
(( $+commands[git-town] )) && source <(git-town completions zsh)

# fuzzy
(( $+commands[fzf] )) && source <(fzf --zsh)
[[ -s "$HOME/.fzf-git/fzf-git.sh" ]] && source $HOME/.fzf-git/fzf-git.sh

export FZF_DEFAULT_COMMAND="fd --hidden --strip-cwd-prefix --exclude .git"
export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
export FZF_ALT_C_COMMAND="fd --type=d --hidden --strip-cwd-prefix --exclude .git"
export FZF_CTRL_R_OPTS="
  --bind 'ctrl-y:execute-silent(echo -n {2..} | pbcopy)+abort'
  --color header:italic
  --header 'Press CTRL-Y to copy command into clipboard'"
export FZF_CTRL_T_OPTS="--preview 'bat -n --color=always --style=numbers --line-range :500 {}'"
export FZF_ALT_C_OPTS="--preview 'eza --tree --color=always {} | head -200'"

_fzf_compgen_path() {
  fd --hidden --exclude .git . "$1"
}

# Use fd to generate the list for directory completion
_fzf_compgen_dir() {
  fd --type=d --hidden --exclude .git . "$1"
}

_fzf_comprun() {
  local command=$1
  shift

  case "$command" in
    cd)           fzf --preview "eza --tree --color=always {} | head -200" "$@" ;;
    export|unset) fzf --preview "eval 'echo $'{}"         "$@" ;;
    ssh)          fzf --preview "dig {}"                   "$@" ;;
    *)            fzf --preview "bat -n --color=always --style=numbers --line-range :500 {}" "$@" ;;
  esac
}

# Accrual
if [[ -d "$HOME/src/accrual" ]]; then
  export AWS_PROFILE=production-admin
  export AWS_CONFIG_FILE="$HOME/.aws/accrual-config"
  export ACCRUAL_ENGINEER=cos
  path+="$HOME/src/accrual/epsilon/0/infrastructure/scripts/bin"
  path+="$HOME/.aim/bin"

  export TURBO_API='https://turbo.accrual.dev'
  export TURBO_TEAM=accrual
  export TURBO_READONLY='true'
  export TURBO_TOKEN='readonly'
  export TURBO_CACHE='local:rw,remote:r'

  eval "$(mise activate zsh)"
fi

#
# opts
#
typeset -U path
path=($^path(N-/))
export PATH

# History configuration
HISTFILE="$HOME/.zsh_history"
HISTSIZE=50000
SAVEHIST=50000
setopt HIST_IGNORE_SPACE       # Ignore commands starting with space
setopt HIST_IGNORE_DUPS        # Ignore consecutive duplicates
setopt HIST_IGNORE_ALL_DUPS    # Remove older duplicate entries
setopt HIST_REDUCE_BLANKS      # Remove superfluous blanks
setopt HIST_VERIFY             # Don't execute immediately on history expansion
setopt INC_APPEND_HISTORY      # Add commands as they are typed
setopt EXTENDED_HISTORY        # Save timestamp and duration
setopt SHARE_HISTORY           # Share history between sessions

# Useful shell options
setopt AUTO_CD                 # cd by typing directory name
setopt AUTO_PUSHD              # Push dir to stack on cd
setopt PUSHD_IGNORE_DUPS       # Don't push duplicates
setopt INTERACTIVE_COMMENTS    # Allow comments in interactive shell
setopt NO_BEEP                 # Disable beep on error

bindkey '^y' autosuggest-accept
bindkey '^[y' yank
bindkey '^[k' kill-line

#
# aliases
#
alias gg="cae && gm && pni && pnb"
alias gp="git pull"
alias gph="git push -u origin HEAD"
alias gphf="git push -f origin HEAD"
alias gpr="gh pr view --web"
alias gprc="gh pr create"
alias gra="gh search prs --owner accrual-dev --author cosn --state open --draft=false --review approved --json number,title,url,repository -q '.[] | \"\(.repository.name)#\(.number)\t\(.title)\t\(.url)\"' | column -t -s \$'\t'"
alias grb="git pull --rebase origin"
alias gs="gh stack"
alias gsi="gh stack init"
alias gsp="gh stack push"
alias gsr="gh stack rebase"
alias gss="gh stack submit"
alias gsy="gh stack sync --prune"
alias gsv="gh stack view --short"

gm() {
  local main; main="$(git rev-parse --abbrev-ref origin/HEAD | sed 's@^origin/@@')"
  git checkout -q "$main" &&
  git pull --rebase --prune origin &&
  local remote=(${(f)"$(git ls-remote --heads origin | awk '{sub(/^refs\/heads\//,"",$2); print $2}')"})
  local local_branches=(${(f)"$(git branch --format='%(refname:short)')"})
  local gone=()
  for b in "${local_branches[@]}"; do
    [[ "$b" == "$main" ]] && continue
    (( ${remote[(Ie)$b]} )) || gone+=("$b")
  done
  (( ${#gone} )) && git branch -D "${gone[@]}"
  return 0
}

ghr() {
  gh api graphql -f query='
  query {
    search(query: "org:accrual-dev is:pr is:open draft:false review-requested:cosn -review:approved -review:changes_requested", type: ISSUE, first: 100) {
      nodes {
        ... on PullRequest {
          number
          title
          url
          repository { name }
          reviewRequests(first: 10) {
            nodes { requestedReviewer { __typename ... on User { login } } }
          }
        }
      }
    }
  }' --jq '.data.search.nodes[] | select(.reviewRequests.nodes[]?.requestedReviewer.login == "cosn") | "\(.repository.name)#\(.number)\t\(.title)\t\(.url)"' \
    | column -t -s $'\t'
}

alias pn="pnpm"
alias pnb="pnpm build"
alias pnbd="pnpm build --dual"
alias pnbr="pnpm build --remote"
alias pnd="pnpm dev"
alias pndd="pnpm dev --dual"
alias pndr="pnpm dev --remote"
alias pnr="pnpm run"
alias pni="pnpm install --recursive"
alias pnir="pnpm in --remote"
alias pnu="pnpm update --recursive"
alias pnur="pnpm update --recursive --remote"
alias pnx="pnpm nx"
alias nb="nx build"
alias nd="nx dev"
alias nt="nx test"

alias s="cd ~/src"

_epsilon_n() {
  if [[ -n "$1" ]]; then
    echo "$1"
  elif [[ "$PWD" =~ /accrual/epsilon/([0-2])(/|$) ]]; then
    echo "${match[1]}"
  else
    echo "0"
  fi
}

ae() {
  local n="$(_epsilon_n "$1")"
  cd "$HOME/src/accrual/epsilon/$n"
}

aei() {
  local n="$(_epsilon_n "$1")"
  cd "$HOME/src/accrual/epsilon/$n/infrastructure"
}

aeit() {
  local n="$(_epsilon_n "$1")"
  cd "$HOME/src/accrual/epsilon/$n/infrastructure/terraform/production"
}

auth() {
  local n="$(_epsilon_n "$1")"
  cd "$HOME/src/accrual/epsilon/$n/apps/babylon/auth-srv"
}

babylon() {
  local n="$(_epsilon_n "$1")"
  cd "$HOME/src/accrual/epsilon/$n/apps/babylon/babylon-db"
}

site() {
  local n="$(_epsilon_n "$1")"
  cd "$HOME/src/accrual/epsilon/$n/apps/babylon/site-srv"
}

api() {
  local n="$(_epsilon_n "$1")"
  cd "$HOME/src/accrual/epsilon/$n/apps/firm/api-srv"
}

app() {
  local n="$(_epsilon_n "$1")"
  cd "$HOME/src/accrual/epsilon/$n/apps/firm/app-srv"
}

firm() {
  local n="$(_epsilon_n "$1")"
  cd "$HOME/src/accrual/epsilon/$n/apps/firm/firm-db"
}

pkg() {
  local n="$(_epsilon_n "$1")"
  cd "$HOME/src/accrual/epsilon/$n/packages"
}

alias asc="cd ~/src/accrual/stellarcom"
alias crm="cd ~/src/accrual/crm"
alias rfd="cd ~/src/accrual/decisions"

alias cae="ae && cls"
alias cat="bat"
alias cc="claude --continue"
alias cs="claude --model claude-sonnet-5-5"
alias cf="claude --model claude-fable-5-2"
alias claude-mem='bun "/Users/cos/.claude/plugins/marketplaces/thedotmack/plugin/scripts/worker-service.cjs"'
alias cls="clear"
alias lg="lazygit"
# eza 0.23.5 consumes stdin as a file list when given no path operand and stdout
# is not a TTY, despite --stdin being opt-in. Piped `ls` then returns nothing
# (exit 0) or blocks forever. Keep eza interactive-only; scripts get real ls.
unalias ls 2>/dev/null  # oh-my-zsh sets one; a function can't be defined over it
ls() {
  if [[ -t 1 ]]; then eza --icons=auto "$@"; else command ls "$@"; fi
}
alias lt="yazi"
alias n="nvim"
alias pg="psql -U postgres"
alias python="python3"
alias tls="tmux list-sessions"

# pnpm
export PNPM_HOME="/Users/cos/Library/pnpm"
case ":$PATH:" in
  *":$PNPM_HOME/bin:"*) ;;
  *) export PATH="$PNPM_HOME/bin:$PATH" ;;
esac
# pnpm end

