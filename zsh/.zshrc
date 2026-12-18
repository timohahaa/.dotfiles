#!/usr/bin/zsh
fpath=($DOTFILES/zsh $fpath)

source $ZDOTDIR/aliases

# NAVIGATION
setopt AUTO_CD           # Go to folder path without using cd.

setopt AUTO_PUSHD        # Push the old directory onto the stack on cd.
setopt PUSHD_IGNORE_DUPS # Do not store duplicates in the stack.
setopt PUSHD_SILENT      # Do not print the directory stack after pushd or popd.

setopt CORRECT           # Spelling correction

# HISTORY

setopt EXTENDED_HISTORY          # Write the history file in the ':start:elapsed;command' format.
setopt SHARE_HISTORY             # Share history between all sessions.
#setopt HIST_EXPIRE_DUPS_FIRST    # Expire a duplicate event first when trimming history.
#setopt HIST_IGNORE_DUPS          # Do not record an event that was just recorded again.
#setopt HIST_IGNORE_ALL_DUPS      # Delete an old recorded event if a new event is a duplicate.
#setopt HIST_FIND_NO_DUPS         # Do not display a previously found event.
#setopt HIST_IGNORE_SPACE         # Do not record an event starting with a space.
#setopt HIST_SAVE_NO_DUPS         # Do not write a duplicate event to the history file.
setopt HIST_VERIFY               # Do not execute immediately upon history expansion.


# PROMPT
source $ZDOTDIR/prompt.zsh


# COMPLETION
autoload -Uz compinit; compinit

export PATH="/opt/homebrew/opt/libpq/bin:$PATH"
export PATH="/Users/timohahaa/Library/Python/3.9/bin:$PATH"

. "$HOME/.local/bin/env"

# pnpm
export PNPM_HOME="/Users/timohahaa/Library/pnpm"
case ":$PATH:" in
  *":$PNPM_HOME/bin:"*) ;;
  *) export PATH="$PNPM_HOME/bin:$PATH" ;;
esac
# pnpm end
