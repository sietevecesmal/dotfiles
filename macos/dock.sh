#!/bin/sh

# DOTFILES_PROFILE can hold several profiles, comma-separated ("personal,work")
has_profile () { case ",${DOTFILES_PROFILE:-}," in *",$1,"*) return 0 ;; esac; return 1; }

dockutil --no-restart --remove all
dockutil --no-restart --add "/Applications/Dia.app"
dockutil --no-restart --add "/System/Applications/Calendar.app"

# Personal-only apps
if has_profile personal; then
  dockutil --no-restart --add "/Applications/Notion.app"
fi

dockutil --no-restart --add "/Applications/Ghostty.app"
dockutil --no-restart --add "/Applications/Visual Studio Code.app"
dockutil --no-restart --add "/Applications/WhatsApp.app"
dockutil --no-restart --add "/Applications/Claude.app"

# Work-only apps, left out on a machine that's also personal
if has_profile work && ! has_profile personal; then
  dockutil --no-restart --add "/Applications/Slack.app"
fi

killall Dock
