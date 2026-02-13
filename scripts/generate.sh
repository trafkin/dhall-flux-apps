#!/bin/bash
# Generate YAML from Dhall app definitions
# Usage: ./scripts/generate.sh [app_name]
#        ./scripts/generate.sh              # generates all apps
#        ./scripts/generate.sh freshrss     # generates only freshrss

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(dirname "$SCRIPT_DIR")"
APPS_DIR="${APPS_DIR:-$PROJECT_DIR/examples}"
GENERATED_DIR="${GENERATED_DIR:-$PROJECT_DIR/generated}"

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

log_info() { echo -e "${GREEN}[INFO]${NC} $1"; }
log_warn() { echo -e "${YELLOW}[WARN]${NC} $1"; }
log_error() { echo -e "${RED}[ERROR]${NC} $1"; }

# Check for dhall-to-yaml
check_dependencies() {
    if ! command -v dhall-to-yaml &> /dev/null; then
        log_error "dhall-to-yaml not found. Install with:"
        echo "  nix-env -i dhall-json"
        echo "  # or"
        echo "  brew install dhall-json"
        exit 1
    fi
}

# Generate YAML for a single app
generate_app() {
    local app_name="$1"
    local dhall_file="$APPS_DIR/${app_name}.dhall"
    local output_dir="$GENERATED_DIR/${app_name}"

    if [[ ! -f "$dhall_file" ]]; then
        log_error "App definition not found: $dhall_file"
        return 1
    fi

    log_info "Generating ${app_name}..."
    mkdir -p "$output_dir"

    # Generate each resource type
    local resources=("namespace" "helmRepository" "helmRelease" "ingress" "cnpgCluster" "kustomization")
    local filenames=("namespace.yaml" "helmrepository.yaml" "helmrelease.yaml" "ingress.yaml" "cnpg.yaml" "kustomization.yaml")

    for i in "${!resources[@]}"; do
        local resource="${resources[$i]}"
        local filename="${filenames[$i]}"
        local output_file="$output_dir/$filename"

        # Try to generate the resource, skip if it doesn't exist in the app definition
        if dhall-to-yaml --explain <<< "(${dhall_file}).${resource}" > "$output_file" 2>/dev/null; then
            log_info "  Generated: $filename"
        else
            rm -f "$output_file"
        fi
    done

    log_info "Done: $output_dir"
}

# Main
main() {
    check_dependencies

    if [[ $# -eq 0 ]]; then
        # Generate all apps
        log_info "Generating all apps..."
        for dhall_file in "$APPS_DIR"/*.dhall; do
            if [[ -f "$dhall_file" ]]; then
                app_name=$(basename "$dhall_file" .dhall)
                generate_app "$app_name"
            fi
        done
    else
        # Generate specific app
        generate_app "$1"
    fi

    log_info "Generation complete!"
}

main "$@"
