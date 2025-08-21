#!/bin/bash

# create_standard_modes.sh - Create custom_modes.yaml with all standard team modes using yq merge
# This script uses yq's native merge functionality to combine multiple YAML files

set -euo pipefail

# Color codes for output
readonly RED='\033[0;31m'
readonly GREEN='\033[0;32m'
readonly YELLOW='\033[1;33m'
readonly BLUE='\033[0;34m'
readonly NC='\033[0m' # No Color

# Configuration
readonly TARGET_FILE="custom_modes.yaml"
readonly TIMESTAMP=$(date +"%Y%m%d_%H%M%S")
readonly BACKUP_FILE="${TARGET_FILE}.backup.${TIMESTAMP}"

# Standard team mode files to include (8 core team modes)
readonly STANDARD_MODES=(
    "roo-team-lead-export.yaml"
    "roo-technical-architect-export.yaml"
    "roo-fullstack-developer-export.yaml"
    "roo-code-reviewer-export.yaml"
    "roo-qa-engineer-export.yaml"
    "roo-debug-specialist-export.yaml"
    "roo-tech-educator-export.yaml"
    "roo-documentation-writer-export.yaml"
)

# Logging functions
log_info() {
    echo -e "${BLUE}[INFO]${NC} $1"
}

log_success() {
    echo -e "${GREEN}[SUCCESS]${NC} $1"
}

log_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

log_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

# Check if yq is available
check_yq() {
    log_info "Checking yq availability..."
    if ! command -v yq &> /dev/null; then
        log_error "yq is not installed or not in PATH"
        log_error "Please install yq: https://github.com/mikefarah/yq"
        exit 1
    fi

    local yq_version
    yq_version=$(yq --version 2>/dev/null | head -n1)
    log_success "Found yq: $yq_version"
}

# Create backup of existing custom_modes.yaml
create_backup() {
    if [[ -f "$TARGET_FILE" ]]; then
        log_info "Creating backup: $BACKUP_FILE"
        cp "$TARGET_FILE" "$BACKUP_FILE"
        log_success "Backup created successfully"
    fi
}

# Validate that all required YAML files exist
validate_source_files() {
    log_info "Validating source files..."
    local missing_files=()

    for file in "${STANDARD_MODES[@]}"; do
        if [[ ! -f "$file" ]]; then
            missing_files+=("$file")
        fi
    done

    if [[ ${#missing_files[@]} -gt 0 ]]; then
        log_error "Missing required files:"
        for file in "${missing_files[@]}"; do
            log_error "  - $file"
        done
        exit 1
    fi

    log_success "All ${#STANDARD_MODES[@]} source files found"
}

# Validate YAML syntax of source files
validate_yaml_syntax() {
    log_info "Validating YAML syntax..."
    local invalid_files=()

    for file in "${STANDARD_MODES[@]}"; do
        if ! yq eval '.' "$file" > /dev/null 2>&1; then
            invalid_files+=("$file")
        fi
    done

    if [[ ${#invalid_files[@]} -gt 0 ]]; then
        log_error "Invalid YAML syntax in files:"
        for file in "${invalid_files[@]}"; do
            log_error "  - $file"
        done
        exit 1
    fi

    log_success "All YAML files have valid syntax"
}

# Create the merged custom_modes.yaml using yq's native merge functionality
create_merged_yaml() {
    log_info "Creating merged custom_modes.yaml using yq merge..."

    # Create a temporary file to build the merge command
    local temp_file=$(mktemp)

    # Execute the merge and write to target file with proper formatting
    yq eval-all -r --indent 2 '. as $item ireduce ({}; . *+ $item)' "${STANDARD_MODES[@]}" > "$temp_file"

    # Validate the merged result
    if ! yq eval '.' "$temp_file" > /dev/null 2>&1; then
        log_error "Generated YAML has invalid syntax"
        rm -f "$temp_file"
        exit 1
    fi

    # Move the temporary file to the target location
    mv "$temp_file" "$TARGET_FILE"

    log_success "Successfully created $TARGET_FILE with ${#STANDARD_MODES[@]} standard team modes"
}

# Validate the final result
validate_result() {
    log_info "Validating final result..."

    if [[ ! -f "$TARGET_FILE" ]]; then
        log_error "Target file $TARGET_FILE was not created"
        exit 1
    fi

    # Check if the file has valid YAML syntax
    if ! yq eval '.' "$TARGET_FILE" > /dev/null 2>&1; then
        log_error "Generated $TARGET_FILE has invalid YAML syntax"
        exit 1
    fi

    # Count the number of modes in the result
    local mode_count
    mode_count=$(yq eval '.customModes | length' "$TARGET_FILE" 2>/dev/null || echo "0")

    if [[ "$mode_count" -eq 0 ]]; then
        log_warning "No modes found in the generated file"
    else
        log_success "Generated file contains $mode_count modes"
    fi

    # Show file size
    local file_size
    file_size=$(du -h "$TARGET_FILE" | cut -f1)
    log_info "Generated file size: $file_size"
}

# Display summary
show_summary() {
    log_success "=== MERGE COMPLETED SUCCESSFULLY ==="
    log_info "Target file: $TARGET_FILE"
    log_info "Standard modes merged: ${#STANDARD_MODES[@]}"
    log_info "Backup: $BACKUP_FILE"

    if [[ -f "$TARGET_FILE" ]]; then
        local mode_count
        mode_count=$(yq eval '.customModes | length' "$TARGET_FILE" 2>/dev/null || echo "unknown")
        log_info "Total modes in result: $mode_count"
    fi

    echo
    log_info "Standard team modes included:"
    for file in "${STANDARD_MODES[@]}"; do
        log_info "  ✓ $file"
    done
    echo
}

# Main execution
main() {
    log_info "Starting standard team modes merge process..."
    echo

    # Execute all steps
    check_yq
    create_backup
    validate_source_files
    validate_yaml_syntax
    create_merged_yaml
    validate_result
    show_summary

    log_success "Standard team modes merge completed successfully!"
}

# Run main function
main "$@"
