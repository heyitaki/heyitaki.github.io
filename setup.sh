#!/bin/bash
# Sets up a new Mac from the private repo heyitaki/dotfiles. Run it with:
#   /bin/bash -c "$(curl -fsSL https://akshath.me/setup.sh)"
# bash -c keeps the terminal as stdin, so the prompts and sign-ins can read from it.
set -euo pipefail

# One password prompt for the whole run. The loop keeps sudo's timestamp fresh until setup ends, and
# HOMEBREW_SUDO_CHECKED stops Homebrew resetting it before its first sudo call, which would ask again mid-install.
sudo -v
while kill -0 "$$"; do sudo -n true; sleep 50; done 2>/dev/null &
export HOMEBREW_SUDO_CHECKED=1

if [[ ! -x /opt/homebrew/bin/brew ]]; then
  # Non-interactive skips Homebrew's press-Return prompt. The sudo above already answered its password check.
  # Assigned first so set -e stops on a failed download.
  brew_install=$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)
  NONINTERACTIVE=1 /bin/bash -c "$brew_install"
fi
eval "$(/opt/homebrew/bin/brew shellenv bash)"
command -v gh >/dev/null || brew install gh

# gh as the only git credential helper for the pull below, as the tracked ~/.gitconfig sets once setup links it.
# It also stops gh auth login asking whether to set up git.
export GIT_CONFIG_COUNT=2 GIT_CONFIG_KEY_0=credential.https://github.com.helper GIT_CONFIG_VALUE_0='' \
  GIT_CONFIG_KEY_1=credential.https://github.com.helper GIT_CONFIG_VALUE_1='!gh auth git-credential'
gh auth status --hostname github.com >/dev/null 2>&1 \
  || gh auth login --hostname github.com --git-protocol https --web --clipboard
if [[ -d ~/code/dotfiles/.git ]]; then
  git -C ~/code/dotfiles pull --ff-only || echo "WARN: could not update ~/code/dotfiles, running it as it is" >&2
else
  gh repo clone heyitaki/dotfiles ~/code/dotfiles
fi
unset GIT_CONFIG_COUNT GIT_CONFIG_KEY_0 GIT_CONFIG_VALUE_0 GIT_CONFIG_KEY_1 GIT_CONFIG_VALUE_1
exec ~/code/dotfiles/setup.sh
