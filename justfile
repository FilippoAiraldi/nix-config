# Variables (override via environment or `just --set`)
hostname    := `hostname -s`
flake       := ".#" + hostname
rebuild_cmd := if os() == "macos" { "darwin-rebuild" } else { "nixos-rebuild" }

# List available recipes (running `just` runs this recipe, since it is first)
[private]
default:
    @just --list

# Rebuild the NixOS/nix-darwin configuration
switch flake=flake:
    @echo "Rebuilding with {{rebuild_cmd}}..."
    sudo {{rebuild_cmd}} switch --flake {{flake}}
    @echo "Rebuild complete."

# Stage all changes (flakes ignore untracked files) and rebuild
rebuild flake=flake: && (switch flake)
    git add .

# Run Nix garbage collection
nix-gc:
    @echo "Collecting Nix garbage..."
    nix-collect-garbage -d
    @echo "Garbage collection complete."

# Update flake inputs
flake-update:
    @echo "Updating flake inputs..."
    nix flake update
    @echo "Flake update complete."

# Check the flake for issues
flake-check:
    @echo "Checking flake..."
    nix flake check
    @echo "Flake check complete."

# Show the value and other fields of an option
flake-option opt flake=flake:
    nixos-option --flake {{flake}} {{opt}}

# Format the repository
fmt:
    nix fmt
