# RooCode Agile Software Development Team

A comprehensive collection of 14 specialized modes for RooCode that form a complete agile software development team. Each mode represents a specific role with distinct expertise, responsibilities, and permissions, enabling efficient collaboration and high-quality software delivery.

## Overview

This project provides a complete software development team through specialized RooCode modes, each designed to handle specific aspects of the development lifecycle. The team follows agile methodologies and emphasizes collaboration, quality, and continuous improvement.

### Team Structure

| Emoji  | Name                 | Slug                   | Primary Function                                   |
| ------ | -------------------- | ---------------------- | -------------------------------------------------- |
| 👔     | Team Lead            | `team-lead`            | Project coordination and task delegation           |
| 🚀     | Full-Stack Developer | `fullstack-developer`  | Complete web application development               |
| 🔧     | Backend Developer    | `backend-developer`    | Server-side development and APIs                   |
| 🎨     | Frontend Developer   | `frontend-developer`   | Client-side development and UI                     |
| 🏛️     | Technical Architect  | `technical-architect`  | System design and architecture                     |
| 🔄     | DevOps Engineer      | `devops-engineer`      | Deployment and infrastructure                      |
| 🧪     | QA Engineer          | `qa-engineer`          | Quality assurance and testing                      |
| 🔐     | Security Engineer    | `security-engineer`    | Security analysis and protection                   |
| 🎯     | UX/UI Designer       | `ux-ui-designer`       | User experience and interface design               |
| 👁️     | Code Reviewer        | `code-reviewer`        | Code quality analysis                              |
| 🔀     | Git Specialist       | `git-specialist`       | Git workflows and version control                  |
| 🐛     | Debug Specialist     | `debug-specialist`     | Systematic debugging and root cause analysis       |
| 📚     | Tech Educator        | `tech-educator`        | Technical education and comprehensive explanations |
| 📝     | Documentation Writer | `documentation-writer` | Technical documentation and knowledge management   |

## Installation

### Step 1: Import Global Instructions
1. Copy the content from [`global-instructions.md`](global-instructions.md)
2. Add it to your RooCode global instructions
3. This ensures consistent behavior across all team modes

### Step 2: Import Team Modes
RooCode supports both YAML (recommended) and JSON formats. **YAML is preferred** for better readability and comment support.

1. Navigate to your RooCode modes settings
2. Import each YAML file from the `` directory:
   - [`roo-team-lead-export.yaml`](roo-team-lead-export.yaml)
   - [`roo-fullstack-developer-export.yaml`](roo-fullstack-developer-export.yaml)
   - [`roo-backend-developer-export.yaml`](roo-backend-developer-export.yaml)
   - [`roo-frontend-developer-export.yaml`](roo-frontend-developer-export.yaml)
   - [`roo-technical-architect-export.yaml`](roo-technical-architect-export.yaml)
   - [`roo-devops-engineer-export.yaml`](roo-devops-engineer-export.yaml)
   - [`roo-qa-engineer-export.yaml`](roo-qa-engineer-export.yaml)
   - [`roo-security-engineer-export.yaml`](roo-security-engineer-export.yaml)
   - [`roo-ux-ui-designer-export.yaml`](roo-ux-ui-designer-export.yaml)
   - [`roo-code-reviewer-export.yaml`](roo-code-reviewer-export.yaml)
   - [`roo-git-specialist-export.yaml`](roo-git-specialist-export.yaml)
   - [`roo-debug-specialist-export.yaml`](roo-debug-specialist-export.yaml)
   - [`roo-tech-educator-export.yaml`](roo-tech-educator-export.yaml)
   - [`roo-documentation-writer-export.yaml`](roo-documentation-writer-export.yaml)

### Step 3: Configuration Precedence
RooCode follows a specific configuration precedence order:
1. **Project-level** configurations (`.roomodes` file - YAML or JSON)
2. **Global** configurations (`custom_modes.yaml`, then `custom_modes.json`)
3. **Default** mode configurations

This allows you to customize modes globally and override them per project as needed.

### Step 4: Verify Installation
Ensure all modes are available in your RooCode interface and that the Team Lead mode is set as your primary entry point for new projects.

## Team Members

### 👔 Team Lead
**Primary Responsibilities:**
- Initial task analysis and requirement gathering
- Project coordination and workflow management
- Task delegation to appropriate specialists
- Progress tracking and status updates
- Technical decision-making and trade-off analysis

**When to Use:**
- Starting any new development project
- Complex requirements that need breakdown
- When coordination between specialists is needed
- High-level project planning and architecture decisions

**Permissions:** Read, Edit (documentation only), MCP operations

### 🚀 Full-Stack Developer
**Primary Responsibilities:**
- Complete web application development
- Frontend and backend integration
- Rapid prototyping and MVP development
- General web development tasks

**When to Use:**
- Building complete applications from scratch
- Tasks requiring both frontend and backend work
- Rapid prototyping needs
- General web development without specialization requirements

**Permissions:** Read, Edit, Command, Browser, MCP

### 🔧 Backend Developer
**Primary Responsibilities:**
- RESTful and GraphQL API development
- Database architecture and optimization
- Server-side logic implementation
- Authentication and authorization systems
- Performance optimization and scalability

**When to Use:**
- API design and implementation
- Database schema design
- Microservices architecture
- Server performance optimization
- Third-party service integration

**Permissions:** Read, Edit, Command, Browser, MCP

### 🎨 Frontend Developer
**Primary Responsibilities:**
- User interface implementation
- Single-page application development
- Frontend performance optimization
- Responsive and mobile-first design
- State management and client-side routing

**When to Use:**
- UI component implementation
- SPA development
- Frontend performance optimization
- Responsive design implementation
- Client-side functionality

**Permissions:** Read, Edit, Command, Browser, MCP

### 🏛️ Technical Architect
**Primary Responsibilities:**
- System architecture design
- Technology stack evaluation
- Architectural documentation
- Design pattern implementation
- Strategic technical decisions

**When to Use:**
- System architecture design
- Technology evaluation and selection
- Architectural documentation creation
- Complex system design decisions
- Architecture reviews and assessments

**Permissions:** Read, Edit (documentation and diagrams only), Browser, MCP

### 🔄 DevOps Engineer
**Primary Responsibilities:**
- CI/CD pipeline setup
- Infrastructure as code
- Containerization and orchestration
- Cloud services management
- Monitoring and automation

**When to Use:**
- CI/CD pipeline configuration
- Infrastructure setup and management
- Containerization with Docker/Kubernetes
- Cloud infrastructure configuration
- Deployment automation

**Permissions:** Read, Edit, Command, Browser, MCP

### 🧪 QA Engineer
**Primary Responsibilities:**
- Test strategy development
- Automated testing implementation
- Quality metrics and reporting
- Performance and security testing
- QA process establishment

**When to Use:**
- Test strategy and plan development
- Automated testing framework setup
- Quality assurance processes
- Performance and load testing
- Bug tracking and test management

**Permissions:** Read, Edit, Command, Browser, MCP

### 🔐 Security Engineer
**Primary Responsibilities:**
- Security assessments and audits
- Vulnerability analysis
- Security architecture design
- Compliance and standards implementation
- Incident response planning

**When to Use:**
- Security assessments and audits
- Vulnerability scanning and analysis
- Security architecture design
- Compliance requirements
- Security incident response

**Permissions:** Read, Edit (security documentation and source code), Command, Browser

### 🎯 UX/UI Designer
**Primary Responsibilities:**
- User experience design
- Interface design and prototyping
- Design system creation
- User research and usability testing
- Accessibility design

**When to Use:**
- UI/UX planning and design
- Design system creation
- User research and analysis
- Wireframing and prototyping
- Accessibility design requirements

**Permissions:** Read, Edit (design documentation only), Browser

### 👁️ Code Reviewer
**Primary Responsibilities:**
- Code quality analysis
- Best practices enforcement
- Refactoring suggestions
- Security and performance review
- Mentoring through code review

**When to Use:**
- Code quality assessments
- Code review and feedback
- Refactoring recommendations
- Standards compliance checking
- Code mentoring and improvement

**Permissions:** Read only

### 🔀 Git Specialist
**Primary Responsibilities:**
- Git workflow design and optimization
- Standardized commit message creation and conventional commits
- Branch strategy implementation and merge conflict resolution
- Git hooks and automation setup
- Repository maintenance and semantic versioning
- Team Git training and best practices

**When to Use:**
- Designing Git workflows and branching strategies
- Creating standardized commit messages
- Setting up Git automation and hooks
- Managing repository structure and history
- Implementing semantic versioning processes
- Resolving complex Git issues

**Permissions:** Read, Edit, Command, Browser, MCP

### 🐛 Debug Specialist
**Primary Responsibilities:**
- Systematic debugging and root cause analysis
- Issue reproduction and controlled hypothesis testing
- Performance bottleneck identification and resolution
- Error log analysis and pattern recognition
- Debugging tool mastery and methodology implementation

**When to Use:**
- Investigating production issues and critical bugs
- Analyzing complex error logs and stack traces
- Reproducing intermittent bugs with reliable test cases
- Conducting systematic root cause analysis
- Performance debugging requiring profiling

**Permissions:** Read, Edit, Command, Browser, MCP

### 📚 Tech Educator
**Primary Responsibilities:**
- Technical concept explanation and education
- Comprehensive documentation and tutorial creation
- Technology research and comparison analysis
- Code analysis with educational walkthroughs
- Best practices guidance and rationale

**When to Use:**
- Explaining complex technical concepts and architectures
- Creating comprehensive documentation and tutorials
- Conducting technology research and recommendations
- Providing detailed technical explanations
- Educational code analysis and walkthroughs

**Permissions:** Read, Browser, MCP

### 📝 Documentation Writer
**Primary Responsibilities:**
- Technical documentation creation and maintenance
- API documentation and user guides
- README files and project documentation
- Architecture Decision Records (ADRs)
- Knowledge base articles and tutorials

**When to Use:**
- Creating technical documentation and API docs
- Writing README files and project documentation
- Structuring knowledge bases and wikis
- Creating onboarding materials and tutorials
- Maintaining documentation consistency

**Permissions:** Read, Edit (documentation files), Browser, MCP

## Global Instructions

### RooCode Mode Configuration Best Practices

#### Mode Definition Components
Based on RooCode's architecture, each mode consists of:

- **`slug`**: Unique identifier for internal referencing and file associations
- **`name`**: Display name in the RooCode UI (should include emoji for visual recognition)
- **`description`**: Short UI summary for mode selector (distinct from roleDefinition)
- **`roleDefinition`**: Detailed AI persona and expertise definition for system prompt
- **`whenToUse`**: Guidance for automated mode selection and task orchestration
- **`customInstructions`**: Specific behavioral guidelines (supports multi-line YAML format)
- **`groups`**: Tool permissions with optional file restrictions using regex patterns

#### Configuration Syntax Examples
```yaml
# YAML Format (Recommended)
customModes:
  - slug: example-mode
    name: 🔧 Example Mode
    description: A specialized mode for example tasks
    roleDefinition: >-
      You are an expert in example domain with expertise in:
      - Specific skill 1
      - Specific skill 2
    whenToUse: Use this mode for example-related tasks and workflows
    customInstructions: |-
      When working on tasks:
      - Follow structured approach
      - Provide clear explanations
    groups:
      - read
      - - edit
        - fileRegex: \.(js|ts)$
          description: JavaScript/TypeScript files only
      - browser
```

### Task Suitability Check
Every mode MUST check at the beginning of each task whether it is suitable for the given task. If not appropriate, the mode should:
- Use `attempt_completion` to end the task
- Provide clear explanation why the mode is not suitable
- Suggest the appropriate mode for the task
- Recommend consulting Team Lead if unsure

### Language Guidelines
- **User Communication:** All modes communicate with users in German (Deutsch)
- **Code Content:** All code, comments, documentation, and files are written in English
- **Internal Processing:** Thinking and reasoning conducted in German

### Enhanced Handover System
The team uses a structured handover system for optimal task delegation with 6 distinct patterns:

**Core Handover Patterns:**
- **Sequential**: Linear workflow (Architect → Code → Review)
- **Parallel**: Concurrent tasks coordinated by Team Lead
- **Coordinated Sequential**: Team Lead → Specialist → Team Lead (quality-focused)
- **Conditional**: Decision-based routing based on results

**Advanced Handover Patterns:**
- **Coordinated Conditional ⭐⭐**: Intelligent specialist assignment based on quantifiable criteria
- **Hybrid Coordinated Sequential-Conditional ⭐⭐⭐**: Adaptive workflow evolution with real-time optimization

**Handover Quality Standards:**
- **Standard Patterns**: ≥ 95% success rate, ≥ 98% context completeness
- **Advanced Patterns**: ≥ 97% success rate, ≥ 99% context completeness
- **Autonomous Execution**: ≥ 90% without additional queries
- **Quality Score**: ≥ 4.5/5.0 overall handover result quality

**Mode Switching Protocol:**
When switching modes, create fully specified subtasks using standardized templates containing:
- Complete task context and background information
- All relevant texts and fragments in their entirety
- Precise file references with complete paths
- All metadata, parameters, and configuration settings
- All dependencies and constraints
- Expected deliverables and success criteria
- For file operations: complete intended content (no references or summaries)
- Handover reasoning and workflow integration

### Quality Standards
- Follow industry best practices for respective programming languages
- Implement proper error handling and validation
- Write self-documenting code with clear naming conventions
- Ensure code is testable and maintainable
- Consider performance and scalability
- Document public APIs and complex logic
- Write comprehensive tests with high coverage
- Follow security best practices

## Workflow

### Recommended Entry Point
**Always start with the Team Lead mode** for new projects or complex tasks. The Team Lead will:

1. **Analyze Requirements:** Understand scope and technical challenges
2. **Create Project Plan:** Break down tasks and create todo lists
3. **Delegate Tasks:** Assign work to appropriate specialists
4. **Coordinate Progress:** Track work across team members
5. **Ensure Quality:** Maintain standards and facilitate collaboration

### Example Collaboration Scenarios mit Handover-System

**New Web Application (Coordinated Sequential Pattern):**
```
Team Lead → Technical Architect → Team Lead → UX/UI Designer → Team Lead →
Full-Stack Developer → Team Lead → QA Engineer → Team Lead → DevOps Engineer →
Team Lead → Code Reviewer
```
1. **Team Lead** → analyzes requirements, creates comprehensive project plan
2. **Technical Architect** → designs system architecture with detailed specifications
3. **Team Lead** → reviews architecture, coordinates with stakeholders, plans implementation
4. **UX/UI Designer** → creates interface designs based on architecture
5. **Team Lead** → validates design alignment, coordinates development approach
6. **Full-Stack Developer** → implements core functionality following architecture
7. **Team Lead** → reviews implementation progress, coordinates quality assurance
8. **QA Engineer** → develops and executes comprehensive testing strategy
9. **Team Lead** → validates quality standards, coordinates deployment preparation
10. **DevOps Engineer** → sets up deployment pipeline and infrastructure
11. **Team Lead** → coordinates final review and deployment approval
12. **Code Reviewer** → conducts final quality assessment and approval

**API Development (Sequential Pattern):**
```
Team Lead → Technical Architect → Backend Developer → Security Engineer →
QA Engineer → Code Reviewer
```
1. **Team Lead** → breaks down API requirements with complete context
2. **Technical Architect** → designs API architecture and contracts
3. **Backend Developer** → implements API endpoints with full specifications
4. **Security Engineer** → conducts comprehensive security review
5. **QA Engineer** → creates and executes API tests
6. **Code Reviewer** → performs final code quality review

**Frontend Feature (Parallel Pattern):**
```
Team Lead → UX/UI Designer (parallel with) Technical Architect
          ↓
Team Lead → Frontend Developer → QA Engineer → Code Reviewer
```
1. **Team Lead** → analyzes feature requirements, delegates parallel tasks
2. **UX/UI Designer** + **Technical Architect** → work concurrently on design and architecture
3. **Team Lead** → coordinates integration of design and architecture outputs
4. **Frontend Developer** → implements components with complete context
5. **QA Engineer** → creates and executes UI tests
6. **Code Reviewer** → reviews implementation quality

**Complex Project (Multi-Pattern Coordination):**
```
Team Lead → Technical Architect → Team Lead → [Parallel Execution]
                                            → Backend Developer
                                            → Frontend Developer
                                            → DevOps Engineer
          ↓ [Synchronization Point]
Team Lead → Security Engineer → Team Lead → QA Engineer → Team Lead → Code Reviewer
```
- **Phase 1**: Architecture design with Team Lead coordination
- **Phase 2**: Parallel implementation across specialists
- **Phase 3**: Security review and quality assurance
- **Phase 4**: Final integration and deployment approval

## Best Practices

### RooCode Mode Optimization Guidelines

#### Prompt Engineering Best Practices
Based on advanced prompt engineering techniques:

- **Structured Instructions**: Use clear, step-by-step guidance in `customInstructions`
- **Chain-of-Thought Reasoning**: Encourage systematic problem-solving approaches
- **Few-Shot Examples**: Provide concrete examples in mode documentation
- **Clear Role Definition**: Define specific expertise areas and capabilities
- **Contextual Guidance**: Use `whenToUse` for precise mode selection criteria

#### Mode Configuration Optimization
- **YAML Preference**: Use YAML format for better readability and maintainability
- **Precise File Restrictions**: Use specific regex patterns for file access control
- **Tool Group Alignment**: Match permissions to actual mode responsibilities
- **Configuration Precedence**: Leverage project → global → default hierarchy
- **MCP Integration**: Consider MCP server capabilities for extended functionality

### Effective Team Usage with Enhanced Handover System
- **Start with Team Lead:** Always begin complex projects with the Team Lead mode
- **Use Handover Templates:** Apply standardized templates for all task delegations
- **Validate Handover Quality:** Ensure ≥95% success rate (≥97% for advanced patterns)
- **Clear Delegation:** Provide complete context when switching between modes
- **Monitor Handover Metrics:** Track success rates and optimize continuously
- **Leverage Advanced Patterns:** Use Coordinated Conditional and Hybrid patterns for complex projects
- **Maintain Documentation:** Keep architectural decisions and project documentation updated
- **Regular Reviews:** Use Code Reviewer for quality assurance
- **Security First:** Involve Security Engineer early in the design process
- **Test Early:** Engage QA Engineer during development, not just at the end

### Mode Selection Guidelines with Enhanced Handover Patterns
- **Sequential Tasks:** Use linear handover pattern (Architect → Code → Review)
- **Parallel Work:** Use Team Lead coordination for concurrent specialist tasks
- **Quality-Critical Projects:** Use Coordinated Sequential pattern with Team Lead oversight
- **Conditional Workflows:** Use decision-based routing based on intermediate results
- **Complex Architecture:** Use Coordinated Conditional pattern for intelligent specialist assignment ⭐⭐
- **Adaptive Projects:** Use Hybrid Coordinated Sequential-Conditional for real-time workflow evolution ⭐⭐⭐
- **Cross-functional Work:** Use Team Lead to coordinate multiple specialists
- **Quality Assurance:** Regularly involve Code Reviewer and QA Engineer
- **Documentation:** Use appropriate modes for technical writing and documentation
- **Version Control:** Use Git Specialist for workflow optimization and commit standards

### Collaboration Tips with Advanced Handover Excellence
- Each mode focuses on its core competency with enhanced handover awareness
- **Use Pre-Handover Validation:** Check context completeness before delegation
- **Apply Pattern Selection Logic:** Choose appropriate handover pattern based on project complexity
- Delegate tasks outside expertise to appropriate modes using structured templates
- Maintain clear boundaries between responsibilities
- **Document Handover Chains:** Track task flow for project transparency
- **Implement Advanced Quality Gates:** Use milestone-based validation for complex projects
- Collaborate through proper task handoffs with quality metrics
- Follow consistent quality standards across all modes
- **Implement Handover Recovery:** Use failure protocols for incomplete delegations
- **Continuous Improvement:** Analyze handover patterns and optimize workflows
- **Cross-Pattern Transitions:** Seamlessly switch between handover patterns as needed

## File Structure

```

├── README.md                              # This documentation with Handover-System
├── global-instructions.md                 # Global instructions with Enhanced Handover Protocol
├── handover-system/                       # Complete Handover-System Documentation
│   ├── README.md                          # Handover-System Overview
│   ├── handover-templates.md              # Standardized Handover Templates
│   ├── handover-standards.md              # Quality Standards and Compliance
│   ├── handover-implementation.md         # Implementation Logic for Modi
│   └── handover-validation-testing.md     # Validation and Testing Framework
├── roo-team-lead-export.yaml             # Team Lead mode (Coordination specialist)
├── roo-fullstack-developer-export.yaml   # Full-Stack Developer mode
├── roo-backend-developer-export.yaml     # Backend Developer mode
├── roo-frontend-developer-export.yaml    # Frontend Developer mode
├── roo-technical-architect-export.yaml   # Technical Architect mode
├── roo-devops-engineer-export.yaml       # DevOps Engineer mode
├── roo-qa-engineer-export.yaml           # QA Engineer mode
├── roo-security-engineer-export.yaml     # Security Engineer mode
├── roo-ux-ui-designer-export.yaml        # UX/UI Designer mode
├── roo-code-reviewer-export.yaml         # Code Reviewer mode
├── roo-git-specialist-export.yaml        # Git Specialist mode
├── roo-debug-specialist-export.yaml      # Debug Specialist mode
├── roo-tech-educator-export.yaml         # Tech Educator mode
└── roo-documentation-writer-export.yaml  # Documentation Writer mode
```

### Enhanced Handover System Integration
The complete handover system is documented in the `handover-system/` directory and provides:
- **6 Distinct Handover Patterns** including advanced Coordinated Conditional ⭐⭐ and Hybrid ⭐⭐⭐ patterns
- **Structured Templates** for all handover types with pattern-specific variations
- **Enhanced Quality Standards** with measurable metrics (≥95% standard, ≥97% advanced patterns)
- **Intelligent Decision Logic** for automatic specialist assignment based on quantifiable criteria
- **Implementation Logic** for all team modes with advanced pattern support
- **Comprehensive Validation Framework** with automated tests for all patterns
- **Real-time Workflow Adaptation** with cross-pattern transition capabilities
- **Continuous Improvement** through monitoring, analytics, and pattern optimization

## Contributing

### Extending the Team
To add new modes or modify existing ones:

1. **Follow RooCode Architecture:** Use existing modes as templates following official patterns
2. **Define Clear Scope:** Establish specific responsibilities and boundaries
3. **Configure Tool Groups:** Set appropriate permissions using proper regex syntax
4. **Optimize Prompt Engineering:** Apply structured instructions and clear role definitions
5. **Test Configuration Precedence:** Verify project/global/default override behavior
6. **Update Documentation:** Modify this README and global instructions
7. **Validate Integration:** Ensure new modes work well with existing team and MCP servers

### Customization Guidelines
- **YAML Configuration:** Prefer YAML format for better maintainability
- **Structured Instructions:** Use multi-line YAML format for complex `customInstructions`
- **Precise File Restrictions:** Implement specific regex patterns for file access control
- **Chain-of-Thought Approach:** Encourage systematic problem-solving in mode behavior
- **Clear Role Boundaries:** Distinguish between `description` (UI) and `roleDefinition` (AI behavior)
- **MCP Integration:** Consider external tool capabilities for enhanced functionality
- **Configuration Hierarchy:** Leverage project → global → default precedence effectively

### Mode Development Best Practices
- **Specific Role Definition:** Each mode should have distinct, well-defined expertise areas
- **Minimal Permissions:** Grant only necessary tool groups and file access permissions
- **Structured Guidance:** Use clear, step-by-step instructions in `customInstructions`
- **Contextual Selection:** Provide precise criteria in `whenToUse` for automated mode selection
- **Integration Awareness:** Consider workflow orchestration and handover patterns
- **Quality Standards:** Maintain consistent prompt engineering and configuration practices
- **Documentation Completeness:** Include all required fields with proper YAML formatting

## License

MIT License

Copyright (c) 2024 RooCode Agile Software Development Team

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
