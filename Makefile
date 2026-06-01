.PHONY: help install fish mc ssh vscodium wezterm

COLOR_BLUE := \033[1;34m
COLOR_RESET := \033[0m

define log_module
printf '$(COLOR_BLUE)==> %s$(COLOR_RESET)\n' 'Installing $(1)'
printf '    %s\n' '$(2)'
endef

help:
	printf '%s\n' 'Available targets:'
	printf '  %-12s %s\n' 'install' 'Install all modules'
	printf '  %-12s %s\n' 'fish' 'Create ~/.config/fish file symlinks'
	printf '  %-12s %s\n' 'mc' 'Create ~/.config/mc file symlinks'
	printf '  %-12s %s\n' 'ssh' 'Create ~/.ssh/config symlink and include directories'
	printf '  %-12s %s\n' 'vscodium' 'Create VSCodium user config file symlinks'
	printf '  %-12s %s\n' 'wezterm' 'Create ~/.config/wezterm file symlinks'

install: fish mc ssh vscodium wezterm

fish:
	$(call log_module,fish shell config,linking config.fish plus conf.d scripts and prompt functions)
	mkdir -p "$(HOME)/.config/fish/conf.d" "$(HOME)/.config/fish/functions"
	"$(CURDIR)/scripts/link-file.sh" "$(CURDIR)/modules/fish/config.fish" "$(HOME)/.config/fish/config.fish"
	"$(CURDIR)/scripts/link-file.sh" "$(CURDIR)/modules/fish/conf.d/homebrew.fish" "$(HOME)/.config/fish/conf.d/homebrew.fish"
	"$(CURDIR)/scripts/link-file.sh" "$(CURDIR)/modules/fish/conf.d/jetbrains.fish" "$(HOME)/.config/fish/conf.d/jetbrains.fish"
	"$(CURDIR)/scripts/link-file.sh" "$(CURDIR)/modules/fish/conf.d/orbstack.fish" "$(HOME)/.config/fish/conf.d/orbstack.fish"
	"$(CURDIR)/scripts/link-file.sh" "$(CURDIR)/modules/fish/conf.d/vscodium.fish" "$(HOME)/.config/fish/conf.d/vscodium.fish"
	"$(CURDIR)/scripts/link-file.sh" "$(CURDIR)/modules/fish/functions/draw_line.fish" "$(HOME)/.config/fish/functions/draw_line.fish"
	"$(CURDIR)/scripts/link-file.sh" "$(CURDIR)/modules/fish/functions/fish_prompt.fish" "$(HOME)/.config/fish/functions/fish_prompt.fish"

mc:
	$(call log_module,Midnight Commander config,linking ini into ~/.config/mc)
	mkdir -p "$(HOME)/.config/mc"
	"$(CURDIR)/scripts/link-file.sh" "$(CURDIR)/modules/midnight-commander/ini" "$(HOME)/.config/mc/ini"

ssh:
	$(call log_module,SSH client config,linking ~/.ssh/config and preparing local include directory)
	mkdir -p "$(HOME)/.ssh" "$(HOME)/.ssh/config.d"
	"$(CURDIR)/scripts/link-file.sh" "$(CURDIR)/modules/ssh/config" "$(HOME)/.ssh/config"

vscodium:
	$(call log_module,VSCodium user settings,linking settings.json for the current OS)
	case "$$(uname -s)" in \
		Darwin) vscodium_user_dir="$(HOME)/Library/Application Support/VSCodium/User" ;; \
		Linux) vscodium_user_dir="$(HOME)/.config/VSCodium/User" ;; \
		*) printf '%s\n' "Unsupported OS for VSCodium config: $$(uname -s)" >&2; exit 1 ;; \
	esac; \
	mkdir -p "$$vscodium_user_dir"; \
	"$(CURDIR)/scripts/link-file.sh" "$(CURDIR)/modules/vscodium/settings.json" "$$vscodium_user_dir/settings.json"

wezterm:
	$(call log_module,WezTerm config,linking wezterm.lua and keybindings.lua)
	mkdir -p "$(HOME)/.config/wezterm"
	"$(CURDIR)/scripts/link-file.sh" "$(CURDIR)/modules/wezterm/wezterm.lua" "$(HOME)/.config/wezterm/wezterm.lua"
	"$(CURDIR)/scripts/link-file.sh" "$(CURDIR)/modules/wezterm/keybindings.lua" "$(HOME)/.config/wezterm/keybindings.lua"
