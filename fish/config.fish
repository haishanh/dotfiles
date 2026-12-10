if status is-interactive && test -f ~/.config/fish/custom/fzf.fish
  source ~/.config/fish/custom/fzf.fish
  fzf_key_bindings
end

# set -gx ATUIN_SESSION (atuin uuid)

# if status is-interactive
# #   # https://github.com/atuinsh/atuin
#   atuin init fish | source
# end

# fish_add_path: with -P we Manipulate PATH directly (not adding to ~/.config/fish/fish_variables fish_user_paths)
fish_add_path -P ~/.usr/bin
# go / golang
fish_add_path -P ~/go/bin
# rust / cargo / rustup
set --local t ~/.cargo/bin
if [ -d $t ]; fish_add_path -P $t; end
# python uv / mise
fish_add_path -P ~/.local/bin
# homebrew ruby
fish_add_path -P /opt/homebrew/opt/ruby/bin
# deno
# https://deno.land/install.sh will install deno to ~/.deno/bin/deno
# deno install script will also create ~/.deno/env.fish, which we can "source"
# below directive should do the same
fish_add_path -P ~/.deno/bin

# Postgres.app
set --local t /Applications/Postgres.app/Contents/Versions/latest/bin
if [ -d $t ]; fish_add_path -P $t; end

# turso
set --local t "$HOME/.turso"
if [ -d $t ]; fish_add_path -P $t; end

if test -x /opt/homebrew/bin/brew
  eval "$(/opt/homebrew/bin/brew shellenv fish)"
else if test -x /home/linuxbrew/.linuxbrew/bin/brew
  eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv fish)"
end

# set -x https_proxy http://127.0.0.1:7890
# set -x http_proxy http://127.0.0.1:7890
# set -x all_proxy socks5://127.0.0.1:7890
# set -x HTTPS_PROXY http://127.0.0.1:7890
# set -x HTTP_PROXY http://127.0.0.1:7890
# set -x ALL_PROXY socks5://127.0.0.1:7890

set -gx LANG en_US.UTF-8
set -gx LC_CTYPE en_US.UTF-8
set -gx LC_ALL en_US.UTF-8

set -gx EDITOR nvim
set -gx VISUAL nvim
set -gx FZF_DEFAULT_COMMAND "fd --type file --color=always"
set -gx FZF_CTRL_T_COMMAND "$FZF_DEFAULT_COMMAND"
set -gx FZF_DEFAULT_OPTS "--ansi"
set -g fish_greeting "~~~"

# no proxy
# https_proxy= http_proxy= all_proxy= HTTPS_PROXY= HTTP_PROXY= ALL_PROXY=

# pnpm
set -gx PNPM_HOME "$HOME/Library/pnpm"
fish_add_path -P $PNPM_HOME/bin
# pnpm end

zoxide init fish | source

alias ls eza
# alias vim nvim

# Added by OrbStack: command-line tools and integration
# This won't be added again if you remove it.
source ~/.orbstack/shell/init2.fish 2>/dev/null || :

# bun
set --export BUN_INSTALL "$HOME/.bun"
fish_add_path -P $BUN_INSTALL/bin

# The next line updates PATH for the Google Cloud SDK.
set --local t "$HOME/.usr/lib/google-cloud-sdk/path.fish.inc"
if [ -f $t ]; . $t; end

set --local t "$HOME/.antigravity/antigravity/bin"
if [ -d $t ]; fish_add_path -P $t; end

# fnm
# fnm env --use-on-cd | source
set FNM_PATH "/opt/homebrew/opt/fnm/bin"
if [ -d "$FNM_PATH" ]
  fnm env | source
end

# active mise
# https://mise.jdx.dev/getting-started.html#activate-mise
if test -x "$HOME/.local/bin/mise"
  $HOME/.local/bin/mise activate fish | source
end

# local.fish
set --local t "$HOME/.config/fish/local.fish"
if [ -f $t ]
  source $t
end
