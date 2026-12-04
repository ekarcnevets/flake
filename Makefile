.PHONY: bootstrap init switch build update clean check fmt help nix homebrew hostname

HOSTS := $(sort $(notdir $(wildcard hosts/*)))

# Jamf names the work Mac after its serial number and won't let us rename it.
HOST = $$(h=$$(hostname | cut -d. -f1); case $$h in (NS-Mac-*) echo wagestation;; (*) echo $$h;; esac)

# Default target
help:
	@echo "Available targets:"
	@echo "  make bootstrap - Full setup: install deps, build, activate, init"
	@echo "  make hostname  - Set machine hostname to a supported configuration"
	@echo "  make switch    - Build and activate the configuration"
	@echo "  make build     - Build the configuration without activating"
	@echo "  make update    - Update flake inputs"
	@echo "  make clean     - Remove build artifacts"
	@echo "  make check     - Check flake for errors"
	@echo "  make fmt       - Format nix files"
	@echo "  make init      - Set up git hooks"
	@echo "  make help      - Show this help message"

# Full bootstrap: install deps, set hostname, build, activate, init
bootstrap: nix homebrew hostname switch init
	@printf '\033[1;34m==> Done! Restart your shell: exec zsh\033[0m\n'

# Install Nix if missing
nix:
	@if command -v nix >/dev/null 2>&1; then \
		printf '\033[1;34m==> Nix already installed\033[0m\n'; \
	else \
		printf '\033[1;34m==> Installing Nix...\033[0m\n'; \
		curl -fsSL https://install.determinate.systems/nix | sh -s -- install; \
	fi

# Install Homebrew if missing
homebrew:
	@if command -v brew >/dev/null 2>&1; then \
		printf '\033[1;34m==> Homebrew already installed\033[0m\n'; \
	else \
		printf '\033[1;34m==> Installing Homebrew...\033[0m\n'; \
		/bin/bash -c "$$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"; \
	fi

# Ensure hostname has a matching configuration
hostname:
	@current=$(HOST); \
	if [ -d "hosts/$$current" ]; then \
		printf '\033[1;34m==> Hostname "%s" has a configuration\033[0m\n' "$$current"; \
		exit 0; \
	fi; \
	printf '\033[1;33m==> No configuration found for hostname "%s"\033[0m\n' "$$current"; \
	printf '\n'; \
	printf '  1) Keep current hostname (%s)\n' "$$current"; \
	printf '  2) Set a new hostname\n'; \
	printf '\n'; \
	while true; do \
		printf 'Choice [1-2]: '; \
		read choice; \
		case "$$choice" in \
			1) target="$$current"; break;; \
			2) printf 'Enter new hostname: '; \
			   read target; \
			   [ -n "$$target" ] && break; \
			   printf 'Hostname cannot be empty.\n';; \
			*) printf 'Invalid selection, try again.\n';; \
		esac; \
	done; \
	if [ -d "hosts/$$target" ]; then \
		printf '\033[1;34m==> Configuration already exists for "%s"\033[0m\n' "$$target"; \
	else \
		printf '\nSelect a host configuration to clone:\n'; \
		i=1; \
		for h in $(HOSTS); do \
			printf '  %d) %s\n' "$$i" "$$h"; \
			i=$$((i + 1)); \
		done; \
		printf '\n'; \
		while true; do \
			printf 'Template [1-%d]: ' $$(echo $(HOSTS) | wc -w | tr -d ' '); \
			read tchoice; \
			i=1; template=""; \
			for h in $(HOSTS); do \
				if [ "$$i" = "$$tchoice" ]; then \
					template="$$h"; \
					break; \
				fi; \
				i=$$((i + 1)); \
			done; \
			[ -n "$$template" ] && break; \
			printf 'Invalid selection, try again.\n'; \
		done; \
		printf '\033[1;34m==> Cloning hosts/%s to hosts/%s...\033[0m\n' "$$template" "$$target"; \
		cp -r "hosts/$$template" "hosts/$$target"; \
		sed -i '' "s/networking.hostName = \"$$template\"/networking.hostName = \"$$target\"/" "hosts/$$target/default.nix"; \
		sed -i '' "s/darwinConfigurations = {/darwinConfigurations = { $$target = mkDarwinSystem { hostname = \"$$target\"; extraHomeModules = [ .\/hosts\/$$target\/home.nix ]; };/" flake.nix; \
		nix fmt flake.nix; \
		git add --intent-to-add "hosts/$$target"; \
		printf '\033[1;34m==> Created configuration for "%s"\033[0m\n' "$$target"; \
	fi; \
	if [ "$$target" != "$$current" ]; then \
		printf '\033[1;34m==> Renaming machine to "%s"...\033[0m\n' "$$target"; \
		sudo scutil --set ComputerName "$$target"; \
		sudo scutil --set HostName "$$target"; \
		sudo scutil --set LocalHostName "$$target"; \
		printf '\033[1;34m==> Hostname set to "%s"\033[0m\n' "$$target"; \
	fi

# Resolve darwin-rebuild, falling back to the stable profile path when
# /run/current-system has been wiped (e.g. after a macOS major update).
DARWIN_REBUILD = $$(command -v darwin-rebuild || echo /nix/var/nix/profiles/system/sw/bin/darwin-rebuild)

# Build and activate the configuration
switch:
	$(DARWIN_REBUILD) switch --flake .#$(HOST)

# Build without activating
build:
	$(DARWIN_REBUILD) build --flake .#$(HOST)

# Update flake inputs
update:
	nix flake update

# Remove build artifacts
clean:
	rm -rf result result-*

# Check flake for errors
check:
	nix flake check

# Format nix files
fmt:
	fd -e nix -X nix fmt --

# Set up git hooks
init:
	git config core.hooksPath .githooks
