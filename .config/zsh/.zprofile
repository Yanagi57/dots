# Lives in $ZDOTDIR: once .zshenv sets ZDOTDIR, zsh reads .zprofile/.zshrc from there.
# Sourced by login shells only, after .zshenv.
# Env vars live in .zshenv; this file is for PATH and once-per-login setup.

export TERM="kitty"

# ===== PATH =====
export PATH="$PATH:$CARGO_HOME/bin"
eval "$(mise activate zsh --shims)"

# ===== Dirs that tools expect to exist =====
for d in \
  "$XDG_CACHE_HOME/zsh" \
  "$XDG_CONFIG_HOME/git" \
  "$XDG_CONFIG_HOME/claude" \
  "$XDG_CONFIG_HOME/gtk-2.0" \
  "$GNUPGHOME" \
  "$XDG_CACHE_HOME/java-tmp" \
  "$HF_HUB_CACHE"
do
  [ -d "$d" ] || mkdir -p "$d"
done

export DATE=$(date "+%A, %B %e  %_I:%M%P")
