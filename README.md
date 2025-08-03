# Roo Code Agile Software Development Team

A comprehensive collection of 15 specialized modes for RooCode that form a complete agile software development team. The system is built around an Standard Team** that handles most development scenarios, with **additional Specialization Roles** available for specific requirements. Each mode represents a specific role with distinct expertise, responsibilities, and permissions, enabling efficient collaboration and high-quality software delivery.

## Quick Start

**New to RooCode Team?** Start here:

1. **Install**: Use [`custom_modes.yaml`](custom_modes.yaml) for the complete Standard Team (8 core roles)
2. **Import**: Add [`global-instructions.md`](global-instructions.md) to your RooCode global instructions
3. **Begin**: Always start with **Team Lead mode** (`orchestrator`) from the Standard Team for project coordination

**Standard Team handles 90% of development scenarios** - add specializations individually when specific expertise is required.

## Team Overview

### 🎯 Core Principles

- **🔄 Autonomous Collaboration**: Each specialist operates independently while maintaining seamless communication
- **📋 Task-Oriented Focus**: Every interaction accomplishes specific, measurable outcomes
- **🏗️ Incremental Development**: Complex projects broken into manageable phases with continuous validation
- **🔒 Quality Assurance**: Built-in quality gates ensure professional standards
- **🎨 Adaptive Workflows**: System automatically selects appropriate specialists based on task complexity

### 🏛️ Team Structure

**Standard Team:**
The foundation of every RooCode project, designed to handle 90% of development scenarios efficiently:

- **Project Coordination**: Team Lead orchestrates workflows and delegates tasks
- **System Design**: Technical Architect provides strategic technical direction
- **Implementation**: Full-Stack Developer handles end-to-end development
- **Quality Assurance**: Code Reviewer and QA Engineer ensure code quality and testing
- **Problem Solving**: Debug Specialist handles systematic issue resolution
- **Knowledge Transfer**: Tech Educator and Documentation Writer manage learning and documentation

**Specialization Roles:**
Extended capabilities for specific requirements and complex enterprise scenarios:

- **Focused Development**: Backend, Frontend, DevOps, and Security specialists
- **User Experience**: UX/UI Designer for interface and user experience design
- **Process Management**: Git Specialist and Content Writer for specialized workflows

### 🏛️ System Architecture

**Rule Hierarchy (Highest to Lowest Priority):**
1. **SYSTEM INTEGRITY** - Core functionality and safety
2. **TASK CONTINUITY** - Ensure completion through proper escalation
3. **MODE BOUNDARIES** - Respect expertise areas and tool restrictions
4. **QUALITY GATES** - Maintain standards and validation requirements
5. **EFFICIENCY** - Optimize performance and resource usage

**Task Classification:**
- **Simple**: Execute directly within current mode
- **Moderate**: Use todo lists and consider delegation
- **Complex**: Mandatory escalation to Team Lead mode

## Team Members

### 🏛️ Standard Team
*Recommended starting point - handles 90% of development scenarios*

| Role                        | Slug                   | Primary Function                                 | When to Use                                                                   |
| --------------------------- | ---------------------- | ------------------------------------------------ | ----------------------------------------------------------------------------- |
| 👔 **Team Lead**            | `orchestrator`         | Project coordination and task delegation         | Starting projects, complex coordination, multi-specialist tasks               |
| 🏛️ **Technical Architect**  | `architect`            | System design and architecture                   | High-level system design, technology decisions, architectural planning        |
| 🚀 **Full-Stack Developer** | `code`                 | Complete web application development             | MVPs, prototypes, small-medium apps (< 10k LOC)                               |
| 👁️ **Code Reviewer**        | `code-reviewer`        | Code quality analysis                            | Code quality assessment, best practices enforcement, refactoring suggestions  |
| 🧪 **QA Engineer**          | `qa-engineer`          | Quality assurance and testing                    | Test strategies, automated testing, quality metrics, performance testing      |
| 🐛 **Debug Specialist**     | `debug`                | Systematic debugging and analysis                | Production issues, complex bugs, performance debugging, root cause analysis   |
| 📚 **Tech Educator**        | `ask`                  | Technical education and explanations             | Complex concept explanation, comprehensive documentation, technology research |
| 📝 **Documentation Writer** | `documentation-writer` | Technical documentation and knowledge management | API docs, README files, knowledge bases, onboarding materials                 |

### 🔧 Specialization Roles
*Extended capabilities for specific requirements and enterprise scenarios*

| Role                        | Slug                   | Primary Function                                 | When to Use                                                                   |
| --------------------------- | ---------------------- | ------------------------------------------------ | ----------------------------------------------------------------------------- |
| 🔧 **Backend Developer**    | `backend-developer`    | Server-side development and APIs                 | RESTful APIs, databases, microservices, authentication                        |
| 🎨 **Frontend Developer**   | `frontend-developer`   | Client-side development and UI                   | React/Vue/Angular apps, responsive design, performance optimization           |
| 🔄 **DevOps Engineer**      | `devops-engineer`      | Deployment and infrastructure                    | CI/CD pipelines, cloud infrastructure, containerization, monitoring           |
| 🔐 **Security Engineer**    | `security-engineer`    | Security analysis and protection                 | Security assessments, vulnerability analysis, compliance, incident response   |
| 🎯 **UX/UI Designer**       | `ux-ui-designer`       | User experience and interface design             | UI/UX planning, design systems, user research, accessibility design           |
| 🔀 **Git Specialist**       | `git-specialist`       | Git workflows and version control                | Git workflow design, commit standards, automation, repository management      |
| ✍️ **Content Writer**       | `content-writer`       | Content creation and editorial workflows         | Marketing content, blog posts, technical writing, editorial processes         |

### 🔄 Handover System

All mode transitions use standardized templates for complete context transfer:

**Quality Standards:**
- **≥95% Handover Success Rate** for standard patterns
- **≥97% Success Rate** for advanced coordination patterns
- **Complete Context Transfer** with zero information loss
- **Autonomous Execution** with minimal clarification requests

**Handover Patterns:**
- **Sequential**: Linear workflow (Architect → Code → Review)
- **Parallel**: Concurrent tasks coordinated by Team Lead
- **Coordinated Sequential**: Team Lead oversight with continuous quality control
- **Conditional**: Decision-based routing based on intermediate results

## Installation

### Prerequisites
- **RooCode v3.18+** (required for YAML configuration support)
- **RooCode v3.25.4+** (recommended for automatic AGENTS.md integration)
- Access to RooCode modes configuration (UI or file-based)

### Step 1: Import Global Instructions
1. Copy content from [`global-instructions.md`](global-instructions.md)
2. Add to your RooCode global instructions
3. Ensures consistent behavior across all team modes

### Step 2: Choose Installation Method

#### Option A: Standard Team Setup (Recommended)
**Perfect for:** New users, most development scenarios, streamlined workflow

1. **Download**: [`custom_modes.yaml`](custom_modes.yaml) - contains the complete 8-member Standard Team
2. **Install**: Import through RooCode's modes settings or copy to configuration directory
3. **Benefits**: ✅ Complete Standard Team ✅ Single file management ✅ Easy updates ✅ Core workflow coverage

#### Option B: Individual Installation
**Perfect for:** Advanced users, specific requirements, selective installation

1. **Choose**: Select individual mode files based on your specific needs
2. **Download**: Individual YAML files for each desired mode
3. **Install**: Import each file separately through RooCode's modes settings
4. **Benefits**: ✅ Granular control ✅ Minimal footprint ✅ Custom team composition ✅ Flexible configuration

**Standard Team Modes:**
- [`roo-team-lead-export.yaml`](roo-team-lead-export.yaml) (slug: `orchestrator`) - Project coordination
- [`roo-technical-architect-export.yaml`](roo-technical-architect-export.yaml) (slug: `architect`) - System design
- [`roo-fullstack-developer-export.yaml`](roo-fullstack-developer-export.yaml) (slug: `code`) - End-to-end development
- [`roo-code-reviewer-export.yaml`](roo-code-reviewer-export.yaml) - Code quality
- [`roo-qa-engineer-export.yaml`](roo-qa-engineer-export.yaml) - Testing and quality assurance
- [`roo-debug-specialist-export.yaml`](roo-debug-specialist-export.yaml) (slug: `debug`) - Issue resolution
- [`roo-tech-educator-export.yaml`](roo-tech-educator-export.yaml) (slug: `ask`) - Knowledge transfer
- [`roo-documentation-writer-export.yaml`](roo-documentation-writer-export.yaml) - Documentation

**Add Specialization Roles individually when needed:**
- [`roo-backend-developer-export.yaml`](roo-backend-developer-export.yaml) - Server-side focus
- [`roo-frontend-developer-export.yaml`](roo-frontend-developer-export.yaml) - Client-side focus
- [`roo-devops-engineer-export.yaml`](roo-devops-engineer-export.yaml) - Infrastructure and deployment
- [`roo-security-engineer-export.yaml`](roo-security-engineer-export.yaml) - Security analysis
- [`roo-ux-ui-designer-export.yaml`](roo-ux-ui-designer-export.yaml) - User experience design
- [`roo-git-specialist-export.yaml`](roo-git-specialist-export.yaml) - Version control workflows
- [`roo-content-writer-export.yaml`](roo-content-writer-export.yaml) - Content creation

**Note**: These specialization roles are separate files and must be imported individually in addition to the Standard Team.

### Step 3: Configuration Precedence
RooCode follows this hierarchy:
1. **Project-level** (`.roomodes` file)
2. **Global** (`custom_modes.yaml`)
3. **Default** mode configurations

### Step 4: Verify Installation
1. Check all modes appear in RooCode interface
2. Test Team Lead mode as primary entry point
3. Validate modes load with correct permissions

### Installation Comparison

| Feature           | Standard Team Setup | Custom Installation           |
| ----------------- | ------------------- | ----------------------------- |
| **Setup Time**    | ⚡ Fast (1 file)     | 🔄 Moderate (selective)        |
| **Team Coverage** | ✅ 90% of scenarios  | 🎯 Specific requirements       |
| **Maintenance**   | ✅ Simple updates    | 🔧 Manual management           |
| **Customization** | 🎯 Complete system   | 🔧 Granular control            |
| **Best For**      | Most teams, new users | Enterprise, specific needs   |

## Usage & Workflows

### Recommended Entry Point
**Always start with Team Lead mode** for new projects by selecting the `orchestrator` mode in RooCode and describing your project requirements.

The Team Lead will:
1. **Analyze Requirements** and understand scope
2. **Create Project Plan** with structured task breakdown
3. **Delegate Tasks** to appropriate Standard Team members or specialists
4. **Coordinate Progress** across team members
5. **Ensure Quality** through integrated quality gates

### Standard Team Workflow Patterns

#### New Web Application (Standard Team)
```
Team Lead → Technical Architect → Full-Stack Developer →
Code Reviewer → QA Engineer → Documentation Writer
```

**Example:**
1. **Start with Team Lead**: Select `orchestrator` mode and describe: "Build a complete e-commerce platform with user authentication, product catalog, shopping cart, and payment processing"
2. **Team Lead delegates within Standard Team**:
   - Technical Architect: System design
   - Full-Stack Developer: Implementation
   - Code Reviewer: Quality validation
   - QA Engineer: Testing strategy
   - Documentation Writer: User guides

#### API Development (Standard Team)
```
Team Lead → Technical Architect → Full-Stack Developer →
Code Reviewer → QA Engineer → Documentation Writer
```

#### Bug Investigation (Standard Team)
```
Debug Specialist → (Technical Architect if architectural) →
Full-Stack Developer → Code Reviewer
```

### Extended Workflow Patterns (With Specializations)

#### Enterprise Application
```
Team Lead → Technical Architect → Backend Developer + Frontend Developer →
Security Engineer → DevOps Engineer → Code Reviewer → QA Engineer
```

#### Performance Optimization
```
Team Lead → Debug Specialist → Technical Architect →
Backend Developer → DevOps Engineer
```

### Mode Selection Guidelines

**Start with Standard Team (Recommended):**
- **Most projects (90%)**: Use 8-member Standard Team
- **Simple tasks**: Direct specialist from Standard Team
- **Complex projects**: Team Lead coordinates Standard Team

**Add Specializations when needed:**
- **Backend-heavy projects**: Add Backend Developer
- **Complex UI requirements**: Add Frontend Developer + UX/UI Designer
- **Enterprise deployment**: Add DevOps Engineer + Security Engineer
- **Content-heavy projects**: Add Content Writer

**Decision Matrix Examples:**
- **< 10k LOC, standard stack**: Full-Stack Developer (Standard Team)
- **> 10k LOC, complex business logic**: Team Lead → Backend + Frontend specialists
- **High security requirements**: Standard Team + Security Engineer
- **Performance critical**: Standard Team + DevOps Engineer

## Best Practices

### Standard Team First Approach
- **Start with Standard Team** for 90% of development scenarios
- **Begin with Team Lead** (`orchestrator`) for project coordination
- **Use Standard Team workflows** before adding specializations
- **Add specialists only when specific expertise is required**
- **Maintain Standard Team as core foundation** throughout project lifecycle

### Effective Team Usage
- **Standard Team Coverage**: Handles most development scenarios efficiently
- **Structured Handovers**: Complete context transfer within team
- **Quality Gates**: Built-in through Code Reviewer and QA Engineer
- **Knowledge Management**: Tech Educator and Documentation Writer ensure continuity
- **Problem Resolution**: Debug Specialist provides systematic issue resolution

### When to Add Specializations
- **Backend-Heavy Projects**: Add Backend Developer for complex server-side work
- **Frontend-Complex Applications**: Add Frontend Developer + UX/UI Designer
- **Enterprise Deployment**: Add DevOps Engineer + Security Engineer
- **Content-Driven Projects**: Add Content Writer for marketing and editorial needs
- **Version Control Complexity**: Add Git Specialist for advanced workflows

### Mode Collaboration Tips
- **Standard Team First**: Exhaust Standard Team capabilities before specializing
- **Clear Boundaries**: Each mode focuses on core competency
- **Structured Delegation**: Use templates for task handoffs
- **Quality Consistency**: Follow standards across all modes
- **Progress Tracking**: Team Lead coordinates all activities

### Quality Standards
- **Code Quality**: Functional, tested, documented code (Code Reviewer + QA Engineer)
- **Architecture**: Clear design with implementation guidance (Technical Architect)
- **Documentation**: Complete, accurate, maintainable content (Documentation Writer)
- **Knowledge Transfer**: Comprehensive explanations and tutorials (Tech Educator)
- **Problem Resolution**: Systematic debugging and root cause analysis (Debug Specialist)
- **Project Coordination**: Structured delegation and progress tracking (Team Lead)

## Technical Reference

### Mode Configuration
Each mode consists of:
- **`slug`**: Unique identifier for referencing
- **`name`**: Display name with emoji for visual recognition
- **`description`**: User-friendly summary for mode selector
- **`roleDefinition`**: Detailed AI persona and expertise definition
- **`whenToUse`**: Guidance for automated mode selection
- **`customInstructions`**: Specific behavioral guidelines
- **`groups`**: Tool permissions with optional file restrictions

### Configuration Syntax
```yaml
customModes:
  - slug: example-mode
    name: 🔧 Example Mode
    description: Specialized mode for example tasks
    roleDefinition: |-
      Expert in domain with comprehensive expertise in:
      - Specific skill 1 with advanced methodologies
      - Specific skill 2 with industry best practices
    whenToUse: |-
      Use for example-related tasks requiring specialized expertise
    customInstructions: |-
      Follow structured approach:
      1. Analysis Phase: Break down problems
      2. Implementation Phase: Systematic methodology
      3. Validation Phase: Verify against requirements
    groups:
      - read
      - ["edit", { "fileRegex": "\\.(js|ts)$" }]
      - browser
      - mcp
```

### File Structure
```
modes/
├── README.md                                    # This documentation
├── custom_modes.yaml                            # All-in-one configuration
├── global-instructions.md                       # Global behavioral rules
├── docs/                                        # Documentation and artifacts
│   └── .ai-artefacts/                          # AI-generated documentation
├── handover-system/                             # Handover templates and examples
├── roo-*-export.yaml                           # Individual mode files (15 files)
└── AGENTS.md.template                           # Project-specific configuration template
```

### Advanced Features

#### MCP Server Integration
- **JSON-RPC 2.0 Compliance** for all MCP communications
- **Graceful Degradation** when servers unavailable
- **Configuration Hierarchy**: Project → Global → Default
- **Security**: Environment variables for sensitive configuration

#### Quality Metrics
- **Task Completion Rate**: >95% for all initiated tasks
- **Escalation Efficiency**: Complex tasks escalated within 3 steps
- **Context Preservation**: Zero information loss during handovers
- **Handover Success**: ≥95% standard, ≥97% advanced patterns

## Project-Specific Configuration with AGENTS.md

### 📋 Overview

**AGENTS.md** is a standardized system for project-specific configuration of AI coding agents. It enables the definition of project-specific rules, coding standards, and workflows that are automatically considered by all RooCode modes.

**Why use AGENTS.md?**
- **🎯 Project-Specific Standards**: Define specific coding conventions for your project
- **🔄 Automatic Integration**: All RooCode modes automatically read and follow AGENTS.md rules
- **📚 Central Documentation**: A single location for all project-specific development guidelines
- **🏗️ Consistent Quality**: Ensure all team members follow the same standards

### 🚀 Quick Start

1. **Copy Template**: Use [`AGENTS.md.template`](AGENTS.md.template) as starting point
2. **Customize**: Edit the file according to your project requirements
3. **Place**: Save the file as `AGENTS.md` in the project root
4. **Activate**: RooCode automatically detects and uses the configuration

```bash
# Quick start - Copy and customize template
cp AGENTS.md.template AGENTS.md
# Edit AGENTS.md according to your project requirements
```

> **💡 RooCode 3.25.4+ Automatic Integration**
> Starting with RooCode version 3.25.4, `AGENTS.md` is automatically loaded at project startup and integrated into all modes. No manual configuration required!

### 📁 File Placement and Detection

**Agent Rules Specification (RFC 2119 compliant):**

- **MUST**: RooCode modes **must** search for `AGENTS.md` in the project root
- **SHOULD**: Contents **should** be integrated into the agent context
- **MAY**: Modes **may** additionally search for `AGENTS.md` in the current working directory

**Detection Order:**
1. **Project Root**: `/path/to/project/AGENTS.md` (highest priority)
2. **Working Directory**: `./AGENTS.md` (if present)
3. **Combination**: Both files are combined when both exist

### 🛠️ Configuration Hierarchy

RooCode follows this priority order:

```
AGENTS.md (highest priority)
    ↓
Mode-specific configuration
    ↓
Global Instructions
    ↓
Workspace settings (lowest priority)
```

**Practical Meaning:**
- **AGENTS.md overrides** all other configurations
- **Project-specific rules** take precedence over global settings
- **Consistent application** across all modes

### 📝 Template Structure and Customization

The [`AGENTS.md.template`](AGENTS.md.template) contains predefined sections:

#### **Code Quality Standards**
```markdown
## Code Quality

### Language-Specific Standards

#### JavaScript/TypeScript
- Use strict TypeScript configuration
- Prefer `const` over `let`, avoid `var`
- Use async/await over Promise chains
- Tools: ESLint, Prettier, TSConfig strict mode

#### Python
- Follow PEP 8 with 88-character line length
- Use type hints for all functions
- Prefer f-strings over .format()
- Tools: Pylint, Black, mypy
```

#### **Additional Standards**
- **Database Design**: Naming conventions, indexing, normalization
- **API Design**: RESTful principles, versioning, documentation
- **Performance**: Caching strategies, optimization guidelines
- **Accessibility**: WCAG compliance, semantic HTML

### 🔧 Customization Examples

#### **Project-Specific Additions**

```markdown
# AGENTS.md - My E-Commerce Project

## Project-Specific Rules

### Architecture Patterns
- Use microservices architecture with Docker containers
- Implement event-driven communication between services
- Follow Domain-Driven Design (DDD) principles

### Database Standards
- Use PostgreSQL for transactional data
- Use Redis for caching and session storage
- Implement database migrations with Flyway

### API Guidelines
- All APIs must follow OpenAPI 3.0 specification
- Implement rate limiting (100 requests/minute per user)
- Use JWT tokens for authentication
- Version APIs using URL versioning (/api/v1/)

### Testing Requirements
- Minimum 80% code coverage for all services
- Integration tests for all API endpoints
- End-to-end tests for critical user journeys
- Performance tests for high-traffic endpoints
```

#### **Framework-Specific Configuration**

```markdown
### React/Next.js Standards
- Use functional components with hooks
- Implement proper error boundaries
- Use Next.js App Router for routing
- Optimize images with next/image component
- Tools: ESLint React plugin, React Testing Library

### Node.js/Express Standards
- Use Express.js with TypeScript
- Implement proper error handling middleware
- Use Helmet.js for security headers
- Validate input with Joi or Zod
- Tools: Nodemon, Jest, Supertest
```

### 🔄 Integration with RooCode Modes

**Automatic Detection:**
All RooCode modes automatically check for `AGENTS.md` and integrate the contents:

```yaml
# Example: How modes use AGENTS.md
mode_behavior:
  startup_check:
    - check_project_root_for_agents_md: true
    - load_and_parse_content: true
    - integrate_with_system_instructions: true
  
  priority_order:
    1: "AGENTS.md content"
    2: "Mode-specific instructions"
    3: "Global instructions"
    4: "Default behavior"
```

**Practical Application:**
- **Code Mode**: Follows coding standards from AGENTS.md
- **Architect Mode**: Considers architecture guidelines
- **QA Engineer**: Applies testing standards
- **Documentation Writer**: Follows documentation conventions

### 🎯 Best Practices

#### **Content Creation**
- **Be Specific**: Concrete rules instead of vague guidelines
- **Use Examples**: Code examples for better understanding
- **Define Tools**: Specify specific tools and configurations
- **Keep Current**: Regular updates when project changes

#### **Structure**
```markdown
# Recommended AGENTS.md Structure

## Code Quality
### Language-Specific Standards
### Framework Guidelines

## Architecture Standards
### Design Patterns
### Service Communication

## Development Workflow
### Git Workflow
### Code Review Process
### Deployment Pipeline

## Testing Strategy
### Unit Testing
### Integration Testing
### Performance Testing

## Documentation Standards
### API Documentation
### Code Comments
### README Guidelines
```

#### **Maintenance and Updates**
- **Version Control**: Manage AGENTS.md in Git
- **Team Reviews**: Validate changes through code reviews
- **Documentation**: Document changes in commit messages
- **Communication**: Inform team about important changes

### 🔍 Troubleshooting

#### **Common Issues**

**Problem**: AGENTS.md not detected
```bash
# Solution: Check file placement
ls -la AGENTS.md  # Must be in project root
pwd               # Check current directory
```

**Problem**: Rules not being followed
```markdown
# Solution: Check syntax and format
- Use valid Markdown
- No special metadata required
- Use clear, natural language
```

**Problem**: Conflicts between AGENTS.md and global rules
```yaml
# Solution: Understand priority order
priority:
  1: AGENTS.md (overrides everything)
  2: Mode-specific configuration
  3: Global Instructions
  4: Default behavior
```

### 📚 Further Resources

- **Agent Rules Specification**: [GitHub Repository](https://github.com/agent-rules/agent-rules)
- **RFC 2119 Keywords**: MUST, SHOULD, MAY definitions
- **Template File**: [`AGENTS.md.template`](AGENTS.md.template) in this repository
- **Example Configurations**: See template for various languages and frameworks

## Contributing

### Extending the Team
1. **Follow RooCode Architecture** using existing modes as templates
2. **Define Clear Scope** with specific responsibilities and boundaries
3. **Configure Tool Groups** with appropriate permissions and regex patterns
4. **Update Documentation** including this README and global instructions
5. **Test Integration** ensuring compatibility with existing team workflows

### Customization Guidelines
- **YAML Configuration**: Prefer YAML format for better maintainability
- **Structured Instructions**: Use multi-line format for complex `customInstructions`
- **Precise File Restrictions**: Implement specific regex patterns for access control
- **Chain-of-Thought Approach**: Encourage systematic problem-solving
- **Clear Role Boundaries**: Distinguish between UI display and AI behavior

### Mode Development Best Practices
- **Specific Role Definition**: Distinct, well-defined expertise areas
- **Minimal Permissions**: Grant only necessary tool groups and file access
- **Structured Guidance**: Clear, step-by-step instructions
- **Contextual Selection**: Precise criteria for automated mode selection
- **Integration Awareness**: Consider workflow orchestration and handover patterns

## License

MIT License

Copyright (c) 2025 Valgard Trontheim

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.