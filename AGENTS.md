# AGENTS.md - RooCode Agile Software Development Team

## Project Overview

**Project Type**: Zero-Code AI Agent Configuration Collection  
**Purpose**: Comprehensive collection of specialized modes for RooCode forming a complete agile software development team  
**Architecture**: Standard Team + Specialization Roles  
**Repository**: Collection of YAML mode definitions with automated build system  

### Zero-Code Project Nature

**CRITICAL: This project is 100% Zero-Code + Prompt-Engineering implementation** - all functionality is achieved through declarative configuration and advanced prompt engineering, not traditional programming:

- **YAML Mode Definitions**: [`roo-*-export.yaml`](.) files defining agent behavior through pure configuration and prompt engineering
- **Global Instructions**: [`global-instructions.md`](global-instructions.md) with universal behavioral rules as prompt engineering documentation
- **Build System**: [`scripts/build_custom_modes.sh`](scripts/build_custom_modes.sh) for automated YAML assembly (shell script only)
- **Documentation**: Comprehensive guides and examples in Markdown format for prompt engineering patterns

**Zero-Code + Prompt-Engineering Implementation Approach:**
- **No traditional code development** - all functionality through RooCode YAML configuration and prompt engineering
- **Prompt-engineered agent behavior** - define capabilities through structured YAML properties and advanced prompt design
- **Configuration-driven workflows** - handovers, restrictions, and behaviors via YAML and prompt engineering patterns
- **Prompt-based behavioral rules** - behavioral frameworks defined through sophisticated prompt engineering in Markdown files
- **Shell-based automation** - simple YAML validation and assembly scripts only (no traditional code)
- **Advanced prompt architecture** - systematic prompt engineering for mode-specific behaviors and decision-making

## Team Architecture

### Standard Team (Core Modes)
- [`orchestrator`](roo-team-lead-export.yaml) - Project coordination using systematic delegation  
- [`architect`](roo-technical-architect-export.yaml) - Strategic system design and technical blueprints  
- [`code`](roo-fullstack-developer-export.yaml) - Rapid full-stack development and prototyping  
- [`code-reviewer`](roo-code-reviewer-export.yaml) - Quality assessment and constructive feedback  
- [`qa-engineer`](roo-qa-engineer-export.yaml) - Testing strategies and quality validation  
- [`debug`](roo-debug-specialist-export.yaml) - Systematic debugging and root cause analysis  
- [`ask`](roo-tech-educator-export.yaml) - Technical education and comprehensive explanations  
- [`documentation-writer`](roo-documentation-writer-export.yaml) - Technical documentation and knowledge management  

### Specialization Roles (Extended Modes)
- [`backend-developer`](roo-backend-developer-export.yaml) - Server-side development and API design  
- [`frontend-developer`](roo-frontend-developer-export.yaml) - Client-side development and UI implementation  
- [`devops-engineer`](roo-devops-engineer-export.yaml) - Infrastructure and deployment automation  
- [`security-engineer`](roo-security-engineer-export.yaml) - Security analysis and compliance  
- [`ux-ui-designer`](roo-ux-ui-designer-export.yaml) - User experience and interface design  
- [`git-specialist`](roo-git-specialist-export.yaml) - Version control workflows and automation  
- [`content-writer`](roo-content-writer-export.yaml) - Content creation and editorial workflows  

## Configuration Management

### Zero-Code Build System Standards
- **Source of Truth**: Individual [`roo-*-export.yaml`](.) configuration files (no code, pure YAML)
- **Generated Artifact**: [`custom_modes.yaml`](custom_modes.yaml) - **NEVER edit manually** (assembled configuration)
- **Build Command**: [`./scripts/build_custom_modes.sh`](scripts/build_custom_modes.sh) (shell script for YAML assembly)
- **Validation**: `yq` tool for YAML syntax and structure checking (configuration validation only)

### File Organization
```
modes/
├── custom_modes.yaml              # Generated - DO NOT EDIT
├── global-instructions.md         # Universal behavioral rules
├── roo-*-export.yaml              # Individual mode definitions
├── scripts/build_custom_modes.sh  # Build automation
├── docs/                          # Documentation and artifacts
└── input/                         # Original templates (reference only)
```

### Zero-Code + Prompt-Engineering YAML Configuration Standards
All modes implemented through standardized YAML structure with advanced prompt engineering (no traditional code):
- **Emoji Naming**: Consistent visual indicators (🎯 for specialists, 🏛️ for architects, etc.)
- **4-Step Methodology**: Clear **Step1 → Step2 → Step3 → Step4** approach in roleDefinition (prompt-engineered behavior definition)
- **Decision Matrix**: Specific criteria for when to use this mode vs alternatives (prompt-based configuration routing)
- **Tool Groups**: Appropriate permissions with file restrictions when needed (declarative access control)
- **Prompt Engineering Patterns**: Systematic prompt design for role-specific behaviors, decision-making, and workflow orchestration

### Quality Assurance
- **YAML Syntax**: All files must pass `yq eval` validation  
- **Build Process**: Backup creation, error handling, comprehensive logging  
- **Template Consistency**: Standardized structure across all modes  
- **Duplicate Detection**: No duplicate slugs across modes  

## Zero-Code + Prompt-Engineering Development Workflow

### Configuration-First + Prompt-Engineering Approach (No Traditional Development)
1. **Entry Point**: Always start with Team Lead (`orchestrator`) for project coordination (prompt-engineered configuration routing)
2. **Standard Coverage**: Standard Team handles most scenarios through YAML-defined capabilities and prompt-engineered behaviors
3. **Specialization Addition**: Add specific roles only when expertise explicitly required (prompt-based declarative mode selection)
4. **Quality Gates**: Built-in through Code Reviewer and QA Engineer integration (prompt-engineered configuration-driven quality control)

### Zero-Code + Prompt-Engineering Build and Deployment
```bash
# Modify individual YAML configuration files with prompt engineering (no code editing)
vim roo-fullstack-developer-export.yaml

# Rebuild configuration assembly (pure YAML + prompt engineering processing)
./scripts/build_custom_modes.sh

# Validate configuration structure (YAML + prompt engineering validation only)
yq eval '.customModes | length' custom_modes.yaml
```

## Behavioral Framework

**All behavioral rules, handover systems, quality standards, and operational procedures are defined in:**

### 📋 [`global-instructions.md`](global-instructions.md)
- **Comprehensive behavioral rules and frameworks**
- **Universal standards** applying to all modes
- **Handover system** with template-based context transfer  
- **Quality gates** and performance metrics  
- **Security framework** and validation protocols  

**Configuration Precedence**: **AGENTS.md** (project-specific) → **global-instructions.md** (universal) → Mode-specific → Global → Workspace

## Zero-Code + Prompt-Engineering Quality Standards

### YAML Configuration Standards (No Traditional Code + Advanced Prompt Engineering)
- **Indentation**: 2 spaces consistently (pure configuration formatting)
- **String Handling**: Use literal block style (`|-`) for multi-line content (prompt-engineered declarative text blocks)
- **Validation**: All files must pass `yq eval` syntax checking (configuration + prompt engineering validation only)
- **Prompt Engineering Quality**: Systematic prompt design validation for behavioral consistency and effectiveness

### Zero-Code + Prompt-Engineering Build Process Quality
- **Execution Time**: Complete YAML + prompt engineering assembly process within 30 seconds (configuration processing only)
- **Error Recovery**: Graceful handling without full rebuilds (YAML + prompt engineering validation and recovery)
- **Validation Speed**: Quick syntax and structure checking (pure configuration + prompt engineering validation)

### Zero-Code + Prompt-Engineering Integration Testing
```bash
# YAML syntax + prompt engineering validation (configuration + prompt validation only)
for file in roo-*-export.yaml; do
  yq eval '.' "$file" >/dev/null || echo "Invalid: $file"
done

# Configuration + prompt engineering assembly testing (YAML + prompt processing only)
./scripts/build_custom_modes.sh

# Structure validation (declarative configuration + prompt engineering validation)
yq eval '.customModes[] | .slug' custom_modes.yaml | sort | uniq -d
```

## Maintenance Guidelines

### Zero-Code + Prompt-Engineering Update Procedures
1. **Modify Source**: Edit individual `roo-*-export.yaml` files with prompt engineering optimization
2. **Rebuild**: Run `./scripts/build_custom_modes.sh` (automated YAML + prompt engineering assembly)
3. **Validate**: Check syntax, structure, and prompt engineering patterns (configuration + prompt validation only)
4. **Test**: Verify in RooCode environment (prompt-engineered configuration deployment testing)
5. **Commit**: Use conventional commit format (configuration + prompt engineering change tracking)

---

**Project Status**: Zero-Code + Prompt-Engineering Configuration Collection
**Implementation**: Pure YAML configuration + Advanced Prompt Engineering (no traditional code)
**Team Size**: Standard Team + Specialization Roles (prompt-engineered declaratively)
**Build System**: Automated YAML + prompt engineering assembly with validation (configuration processing only)
**Quality Gates**: ≥95% handover success, complete context preservation (prompt-engineered configuration-driven)
**RooCode Compatibility**: v3.18+ required, v3.25.4+ recommended

*This AGENTS.md defines project-specific Zero-Code + Prompt-Engineering standards for the RooCode Agile Software Development Team. All modes automatically integrate these standards as the highest priority configuration override, with universal behavioral rules and prompt engineering patterns defined in [`global-instructions.md`](global-instructions.md).*