#!/usr/bin/env bash
mkdir -p "$HOME/Pictures/Screenshots"
defaults write com.apple.screencapture location "$HOME/Pictures/Screenshots"
killall SystemUIServer || true

# ── Finder ───────────────────────────────────────────────────────────────────
defaults write com.apple.finder AppleShowAllFiles -bool true            # hidden files (toggle: ⌘⇧.)
defaults write NSGlobalDomain AppleShowAllExtensions -bool true         # always show extensions
defaults write com.apple.finder ShowPathbar -bool true                  # path bar (double-click a segment to jump)
defaults write com.apple.finder ShowStatusBar -bool true                # item count + free space
defaults write com.apple.finder _FXShowPosixPathInTitle -bool true      # full path in window title
defaults write com.apple.finder _FXSortFoldersFirst -bool true          # folders on top in windows…
defaults write com.apple.finder _FXSortFoldersFirstOnDesktop -bool true # …and on the desktop
defaults write com.apple.finder FXPreferredViewStyle -string "Nlsv"     # list view by default
defaults write com.apple.finder FXDefaultSearchScope -string "SCcf"     # search current folder, not "This Mac"
defaults write com.apple.finder FXEnableExtensionChangeWarning -bool false
defaults write com.apple.finder NewWindowTarget -string "PfHm"          # new windows open at ~
defaults write com.apple.finder WarnOnEmptyTrash -bool false

# Don't litter .DS_Store on network shares / USB drives (NAS, camera cards)
defaults write com.apple.desktopservices DSDontWriteNetworkStores -bool true
defaults write com.apple.desktopservices DSDontWriteUSBStores -bool true

# Open/Save dialogs (Lightroom exports, browser downloads): expanded by default
defaults write NSGlobalDomain NSNavPanelExpandedStateForSaveMode -bool true
defaults write NSGlobalDomain NSNavPanelExpandedStateForSaveMode2 -bool true

chflags nohidden "$HOME/Library"

killall Finder || true
