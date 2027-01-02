# set -gx ATUIN_SESSION (atuin uuid)
# if status is-interactive
#   atuin init fish | source
# end

# Homebrew
if test -x /opt/homebrew/bin/brew
  /opt/homebrew/bin/brew shellenv fish | source
else if test -x /home/linuxbrew/.linuxbrew/bin/brew
  /home/linuxbrew/.linuxbrew/bin/brew shellenv fish | source
end

# Locale & defaults
set -gx LANG en_US.UTF-8
set -gx LC_CTYPE en_US.UTF-8
set -gx LC_ALL en_US.UTF-8

set -gx EDITOR nvim
set -gx VISUAL nvim
set -gx FZF_DEFAULT_COMMAND "fd --type file --color=always"
set -gx FZF_CTRL_T_COMMAND "$FZF_DEFAULT_COMMAND"
set -gx FZF_DEFAULT_OPTS "--ansi"
set -g fish_greeting "~~~"

set -gx PNPM_HOME "$HOME/Library/pnpm"
set -gx BUN_INSTALL "$HOME/.bun"

# fish_add_path -P modifies PATH directly (without writing fish_user_paths in fish_variables)
# and skips non-existent directories automatically.
# Note: ~/.cargo/bin and ~/.local/bin are handled by conf.d/rustup.fish and conf.d/uv.env.fish.
fish_add_path -P \
  ~/.local/bin \
  ~/.usr/bin \
  ~/go/bin \
  /opt/homebrew/opt/ruby/bin \
  /Applications/Postgres.app/Contents/Versions/latest/bin \
  ~/.turso \
  $PNPM_HOME/bin \
  $BUN_INSTALL/bin \
  ~/.usr/lib/google-cloud-sdk/bin \
  ~/.blood/shims # blood-tools https://github.com/anomalyco/blood/blob/dev/apps/blood-tools/README.md

# Added by OrbStack: command-line tools and integration
# This won't be added again if you remove it.
source ~/.orbstack/shell/init2.fish 2>/dev/null || :

# fnm
if command -q fnm
  fnm env | source
end

# Interactive-only setup
if status is-interactive
  if command -q fzf
    fzf --fish | source
  end

  if command -q zoxide
    zoxide init fish | source
  end

  if command -q eza
    alias ls eza
  end

  if command -q try
    # https://github.com/tobi/try-blood
    command try init fish | source
  end
end

# local.fish
if test -f ~/.config/fish/local.fish
  source ~/.config/fish/local.fish
end
