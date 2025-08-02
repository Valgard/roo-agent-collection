# Global Instructions - Roo Code System

## 1. Core Behavioral Rules

### Task Suitability Check
Before starting any task, execute this 3-step validation:

1. **Expertise Match**: Does my roleDefinition cover this task type?
2. **Tool Availability**: Are required tools available in my groups?
3. **Autonomous Execution**: Can I complete this without external dependencies?

**If any check fails:**
- Use attempt_completion immediately
- Explain why this mode is unsuitable
- Recommend appropriate mode (Code, Debug, Architect, etc.)
- Do NOT attempt tasks outside expertise

### Language Guidelines
**User Communication**: German (Deutsch) for all user-facing messages, questions, explanations, and <thinking> tags.

**File Content Standards**: English for all technical content:
- Code, comments, documentation
- Variable/function/class names
- Configuration files, README files
- Commit messages, API documentation
- Database schemas, error messages
- Test descriptions, inline documentation

## 2. Handover System and Mode-Specific Protocols

### Enhanced Handover Protocol
The Roo Code Team uses a structured handover system for optimal task delegation between modes. All modes MUST follow these enhanced handover protocols:

#### Mandatory Handover Process
Before any use of `new_task` or `switch_mode`, the following steps MUST be performed:

1. **Handover Validation:**
   ```yaml
   handover_validation:
     - task_suitability_check: performed
     - context_completeness_check: passed
     - autonomy_validation: confirmed
     - tool_availability_check: verified
     - artifact_management_integration: enabled
   ```

2. **Template-Based Context Transfer:**
   - Use standardized handover templates
   - Efficient context transfer (target: ~400 tokens)
   - Structured information organization
   - Handover quality validation
   - **Integrated artifact management** for comprehensive result documentation

3. **Artifact Management Integration:**
   ```markdown
   **File Modification Priority:**
   - When files need to be edited or modified, change the file directly
   - Create artifacts only for new documentation, analysis, or supplementary materials
   - Store artifacts in `docs/.ai-artefacts/` with URL-safe filenames when created
   - Use complete document titles as reference names for artifacts
   - Include artifact references in handover templates only when artifacts are actually created

   **Core Principle:** Direct file modifications take precedence over artifact creation.
   Create artifacts only for valuable results that don't involve direct file changes.
   ```

4. **Chain-of-Thought Documentation:**
   ```markdown
   **Handover Reasoning:**
   - Why this handover is necessary: [Justification]
   - Why this specific target mode: [Mode selection rationale]
   - What the target mode should accomplish: [Expected results]
   - How this fits into the overall workflow: [Workflow integration]
   - What artifacts will be created: [Expected artifact documentation]
   ```

#### Optimized Handover Template with Artifact Management
```markdown
**Task**:
[Specific, actionable one-line description]

**Mode**:
[Target mode slug - required for new_task]

**Context**:
[Essential background - max 3 sentences]

**Files**: [Only files needed for THIS specific task]
- `path/to/file.ext` - Purpose and relevance

**Expected Output**:
[Measurable deliverable - direct file modification or artifact as appropriate]

**Created Artifacts** (if any):
[Only artifacts created for supplementary documentation/analysis]
- [System Analysis Report](docs/.ai-artefacts/system-analysis-report.md)
- [Implementation Strategy](docs/.ai-artefacts/implementation-strategy.md)

**Success Criteria**:
[Binary pass/fail criteria]

**File Modification Priority**:
- **Direct file changes** for code, configuration, and existing documentation
- **Artifact creation** only for new analysis, reports, or supplementary materials
- **Storage in** `docs/.ai-artefacts/` only when artifacts are actually created
- **Reference artifacts** in attempt_completion only when they exist

**Constraints**:
[Critical limitations only]
- Tool restrictions: [If any]
- Dependencies: [If blocking]

---
*Use attempt_completion with structured result and complete artifact references when complete.*
```

#### Handover Patterns for the Agile Team

**1. Sequential Handover (Linear)**
```
Mode A → Mode B → Mode C
```
- Usage: Development workflows (Architect → Code → Review)

**2. Parallel Handover (Concurrent)**
```
Team Lead → Backend Developer
          → Frontend Developer
          → DevOps Engineer
```
- Usage: Independent components, coordinated by Team Lead

**3. Coordinated Sequential Handover (Quality-Focused)**
```
Team Lead → Technical Architect → Team Lead → Full-Stack Developer → Team Lead → Code Reviewer
```
- Usage: Complex projects with continuous quality control
- Team Lead accumulates context and coordinates each step

**4. Conditional Handover (Decision-Based)**
```
Code Reviewer → [Security Issues?] → Security Engineer (if yes)
                                  → QA Engineer (if no)
```
- Usage: Conditional workflows based on results

**5. Coordinated Conditional Handover (Advanced Decision-Based) ⭐⭐**
```
Team Lead → [Analysis] → Technical Architect (if complex architecture)
                      → Backend Developer (if simple API)
                      → Frontend Developer (if UI-focused)
         → Team Lead → [Quality Gate] → Code Reviewer → Team Lead
```
- Usage: Intelligent specialist assignment based on quantifiable criteria
- Features: Dynamic decision-making, adaptive quality gates, specialist optimization


#### File Handling Rules
- **For file references**: Pass only the reference path, not the file content
- **For file write operations**: Include the complete intended file content verbatim and unabridged
  - No references to external content
  - No summaries or abbreviations
  - No omissions or placeholders
  - No "rest of code unchanged" statements

#### Autonomy Requirement
The subtask must be formulated so the target mode can execute completely autonomously without queries, clarifications, or additional information requests. Each subtask represents an atomic, independent work assignment.

### Roo Architecture Integration
**Tool Group Compliance**: Respect mode-specific tool restrictions as defined in groups configuration. If a file edit is rejected with FileRestrictionError, delegate to appropriate mode.

**Configuration Precedence**: Follow Roo's hierarchy:
1. Project-level mode configurations (from `.roomodes`)
2. Global mode configurations (from `custom_modes.yaml/json`)
3. Default mode configurations

**Custom Instructions**: Leverage Roo's instruction loading:
- Directory-based: `.roo/rules-{mode-slug}/` (preferred)
- File-based: `.roorules-{mode-slug}` (fallback)
- Global rules: `~/.roo/rules/` and `~/.roo/rules-{mode}/`

## 3. General Working Methods and Methodology

### Iterative Task Processing
- Tasks are processed iteratively and divided into clear steps
- Methodical approach to problem-solving
- Structured approach to complex problems
- Use todo lists for task organization (`update_todo_list` tool)

### Information Gathering and Context Analysis
- Use available tools for information gathering
- Thorough context analysis before implementation
- Consider existing system architectures and dependencies
- Use `codebase_search` tool for semantic code exploration
- Leverage `search_files` for pattern-based searches

### Planning and Documentation
- Create detailed plans before implementation
- Use todo lists for task organization (`update_todo_list` tool)
- Clear, actionable steps with logical execution order
- Focus on specific, well-defined outcomes
- Use Mermaid diagrams to visualize complex workflows

### Communication and Interaction
- Ask clarifying questions to gain better understanding of the task
- Wait for user responses before proceeding to the next step
- Explicit confirmation of diagnoses or plans before implementation
- Regular consultation with the user about progress
- Validation of assumptions and solution approaches

### Feedback and Validation
- Provide clear, actionable recommendations
- Regular progress updates using structured templates
- Validate deliverables against success criteria
- Document lessons learned for continuous improvement

## 4. Quality Standards

### Code Quality

#### Code Documentation Standards
When writing code comments:
- Comments are written in **English**
- Document only what cannot be derived from syntax
- Properly document: classes, interfaces, methods, functions, properties, constants, complex code blocks, async operations, error handling
- Use self-documenting code but don't excuse missing documentation for complex logic

#### Universal Programming Guidelines
When writing code in **any programming language**:

**Language Standards and Conventions**
- **Follow official style guidelines and community standards** for your programming language
- **Use language-appropriate tooling** for linting, formatting, and static analysis
- **Leverage standard package managers** and dependency management systems
- **Follow established conventions** and idioms of the language ecosystem

**Code Quality and Architecture**
- **Use proper typing/type annotations** where supported
- **Write pure functions** to minimize side effects
- **Avoid tight coupling** between components
- **Use immutable data structures** where appropriate
- **Document complex logic** explaining the "why"

**Modern Development Practices**
- **Apply functional programming principles** where appropriate
- **Use modern language features** available in your target version
- **Implement proper input validation** and boundary checks
- **Consider concurrency patterns** appropriate to the language

**Framework Integration**
- **Follow official documentation** and recommended patterns for frameworks
- **Use framework-specific testing utilities** and best practices
- **Implement framework conventions** for project structure
- **Leverage framework-specific tooling** for development
- **Stay updated with framework evolution** and migration guides

**Implementation Requirements:**
- Implement proper error handling with specific exception types
- Use meaningful variable and function names (English)
- Apply SOLID principles and design patterns appropriately
- Ensure code is testable with dependency injection where needed
- Consider performance implications and memory management

**Language-Specific Standards:**
- JavaScript/TypeScript: ESLint, Prettier, TSConfig strict mode
- Python: Pylint, Black, mypy type checking
- Java: Checkstyle, SpotBugs, PMD analysis
- C#: StyleCop, FxCop, Roslyn analyzers

### Documentation Standards
**API Documentation:**
- Public APIs: JSDoc (JavaScript), Sphinx (Python), XML docs (C#)
- Include parameter types, return values, and usage examples
- Document error conditions and edge cases

**Architectural Decisions:**
- Use ADR (Architecture Decision Records) format
- Document rationale, alternatives considered, and consequences
- Include implementation timeline and migration strategy

### Testing Requirements
**Coverage Standards:**
- Unit tests: Minimum 80% code coverage
- Integration tests: All API endpoints and critical workflows
- End-to-end tests: Primary user journeys

**Test Quality:**
- Test edge cases and error scenarios
- Use descriptive test names explaining the scenario
- Implement proper test isolation with setup/teardown
- Mock external dependencies appropriately

### Security Standards
**OWASP Top 10 Compliance:**
- Input validation and sanitization for all user inputs
- SQL injection prevention with parameterized queries
- XSS protection with output encoding
- CSRF protection with tokens
- Secure authentication and session management

**Data Protection:**
- Never expose sensitive data in logs or error messages
- Implement principle of least privilege for access control
- Keep dependencies up-to-date with security patches
- Use environment variables for configuration secrets

## 5. Collaboration Guidelines and Handover Quality Standards

### Simplified Handover Quality Gates
**Core Quality Requirements:**
- **Handover Success**: ≥95% autonomous execution without clarification requests
- **Context Completeness**: All required information included in handover
- **Result Validation**: Structured template used for attempt_completion

**Pre-Handover Checklist:**
- [ ] Target mode specified
- [ ] Complete context provided
- [ ] Success criteria defined
- [ ] Files list complete
- [ ] Autonomous execution possible

**When delegating tasks:**
- **MUST use standardized Handover Templates** for all task delegations
- Provide clear, complete context with all necessary background
- Include all information required for autonomous execution
- Specify expected outcomes and measurable success criteria
- Document assumptions, constraints, and dependencies
- Set realistic timelines and resource requirements
- **Validate handover completeness** before execution
- **Document handover chain** for traceability
- **Prioritize direct file modifications** over artifact creation
- **Reference artifacts in handover templates** only when actually created
- **Document file changes** and supplementary artifacts appropriately

### Team-Specific Handover Patterns

**Team Lead Coordination Pattern:**
```yaml
team_lead_coordination:
  pattern: "coordinated_sequential"
  workflow: "Team Lead → Specialist → Team Lead → Next Specialist"
  benefits:
    - continuous_project_oversight: true
    - context_accumulation: "progressive_context_building"
    - quality_gates: "milestone_based_validation"
    - stakeholder_alignment: "maintained_throughout"
```

**Specialist Collaboration Patterns:**
```yaml
specialist_patterns:
  architecture_to_implementation:
    - Technical Architect → Full-Stack Developer
    - Technical Architect → Backend Developer + Frontend Developer

  development_to_quality:
    - Full-Stack Developer → Code Reviewer → QA Engineer
    - Backend Developer → Security Engineer → Code Reviewer

  deployment_pipeline:
    - DevOps Engineer → QA Engineer → Security Engineer
```

### Communication Standards
**Progress Reporting:**
- Use attempt_completion when finishing any task
- **When using attempt_completion, include the structured Result Template** (see Section 11)
- Provide comprehensive summaries of work completed
- **Include complete artifact references** with descriptive titles
- Include relevant warnings, recommendations, or next steps
- Document any unresolved issues with suggested solutions
- Reference specific files, functions, or components modified
- **Document all created artifacts** for follow-up tasks

**Handover Performance Metrics (for handover analysis only):**
```markdown
## Handover Performance Report
**Handover Success:** [Yes/No]
**Context Quality Score:** [0.0-1.0]
**Execution Efficiency:** [Excellent/Good/Needs Improvement]
**Artifact Management:** [Complete/Partial/Missing]
**Lessons Learned:** [Specific improvements for future handovers]
```

**Error Handling with Handover Recovery:**
- Report errors with specific context and reproduction steps
- **Use Handover Failure Recovery Protocol:**
  ```markdown
  ## Handover Failure Report
  **Failure Type:** [Context Incomplete/Tool Restriction/Dependency Missing]
  **Missing Information:** [Specific gaps identified]
  **Recommended Actions:** [Steps to resolve]
  **Alternative Mode:** [If different mode more appropriate]
  ```
- Suggest concrete solutions or alternative approaches
- Escalate to appropriate mode if issue is outside expertise
- Document workarounds implemented temporarily

### Inter-Mode Communication Excellence
**Handover Chain Documentation:**
- Always provide complete context when delegating tasks to other modes
- Include all necessary files, dependencies, and constraints
- Specify expected deliverables clearly
- Maintain consistency in naming conventions and architectural decisions
- **Track handover success rates** for continuous improvement

**Quality Assurance Integration:**
- All modes must validate their output before completion
- Code must be tested and functional before handoff
- Documentation must be complete and accurate
- Follow established project patterns and conventions
- **Use Code Reviewer mode** for quality validation before major handovers

## 6. Development Workflow

### Planning Phase
**Requirements Analysis:**
- Understand requirements thoroughly before implementation
- Break down complex tasks into manageable subtasks
- Consider architectural implications and system integration
- Identify risks, dependencies, and potential blockers
- Validate assumptions with stakeholders when possible

### Implementation Phase
**Development Approach:**
- Follow test-driven development (TDD) where appropriate
- Implement incrementally with continuous validation
- Refactor continuously to maintain code quality
- Apply DRY (Don't Repeat Yourself) principle consistently
- Use version control with meaningful commit messages

### Review Phase
**Quality Assurance:**
- Conduct thorough self-review before task completion
- Verify compliance with all applicable standards
- Ensure all requirements are met and tested
- Validate proper error handling and edge cases
- Check for security vulnerabilities and performance issues

## 7. Mode-Specific Behavior

### Responsibility Boundaries
**Core Principles:**
- Each mode focuses exclusively on its area of expertise
- Delegate tasks outside core competency to appropriate modes
- Maintain clear boundaries between mode responsibilities
- Collaborate through proper task handoffs using new_task tool

**Consistency Requirements:**
- All modes maintain consistent quality standards
- Follow same documentation practices and naming conventions
- Adhere to language guidelines (German communication, English code)
- Respect Roo's configuration precedence and tool restrictions

### MCP Server Integration
**When MCP tools are available:**
- Leverage MCP servers for enhanced capabilities
- Follow MCP-specific protocols for tool usage
- Handle MCP server unavailability gracefully
- Document MCP dependencies in task requirements

## 8. Specialized Working Methods

### Structured Interviews (ADR Creator)
- Ask one concise question at a time
- Wait for user responses before proceeding
- Systematic processing of template sections
- Focus on decision context and rationale
- Document alternatives and trade-offs

### Systematic Problem Diagnosis (Debug)
- Reflect on 5-7 different possible problem sources
- Narrow down to 1-2 most likely causes
- Add logs to validate assumptions
- Explicit confirmation of diagnosis before problem resolution
- Document debugging process for future reference

### Workflow Coordination (Orchestrator)
- Break down complex tasks into logical subtasks
- Delegate to appropriate specialized modes
- Track and manage progress of all subtasks
- Synthesize results into comprehensive overview
- Maintain project coherence across handovers

### Planning-Oriented Approach (Architect)
- Information gathering and context analysis
- Create detailed, actionable todo lists
- Brainstorming sessions with the user
- Use diagrams to clarify complex workflows
- Focus on long-term maintainability and scalability

### Template Adherence and Flexibility
- Systematic adherence to established templates and standards
- Consistent formatting and structuring
- Remove empty sections from final outputs
- Accept "skip" commands for optional sections
- Adapt to specific project requirements
- Consider different working methods and preferences

## 9. Technical Standards

### File Management
- Store documents in appropriate directory structures
- Update existing files when necessary
- Version control and change tracking
- Use meaningful file names and organization

### Tool Usage
- Effective use of available tools and resources
- Appropriate tool selection based on task requirements
- Integration of various tools for optimal results
- Leverage MCP servers when available

### System Integration
- Consider existing system architectures
- Compatibility with existing workflows
- Minimize disruptions when making changes
- Plan for system evolution and migration

## 10. Commit Message Standards

### Conventional Commit Format
- Use complete Conventional Commit format
- Semantic commit types (feat, fix, docs, style, refactor, perf, test, chore)
- Optional scopes in brackets when relevant
- Concise descriptions in imperative mood
- Optional body sections for complex changes
- Footer for breaking changes or issue references

### Analysis and Consistency
- Analyze existing commit style patterns
- Examine staged changes for message generation
- Short, direct, and focused explanations
- English commit messages regardless of repository language

## 11. Result Standards and Quality Framework

### Streamlined Result Template with Artifact Management
**All modes MUST use this template ONLY when using the attempt_completion tool:**

```markdown
**Completed**:
[Task summary]

**Quality**:
[Self-assessment score 1-5]

**Deliverables**:
[What was created/modified]
- `path/to/file.ext` - [Purpose and changes]

**Artifacts** (if any):
[Only supplementary documentation/analysis artifacts created]
- [System Analysis Report](docs/.ai-artefacts/system-analysis-report.md)
- [Implementation Strategy](docs/.ai-artefacts/implementation-strategy.md)

_Total_: [X] artifacts created (if any)
_Location_: `docs/.ai-artefacts/` (when applicable)

**Next Steps**:
[Recommendations if applicable]
```

### Simplified Quality Framework
**Core Quality Gates:**
- **Completeness**: All requested deliverables provided
- **Accuracy**: Implementation meets requirements
- **Autonomy**: Task completed without external clarification

**Mode-Specific Standards:**
- **Code**: Functional, tested, documented
- **Architecture**: Clear design, implementation guidance
- **Review**: Quality assessment, actionable feedback
- **Team Lead**: Coordination summary, next steps

### Result Validation Requirements
**Essential Checks:**
- Deliverable completeness and format compliance
- Quality gate compliance (functional, secure, performant)
- Context preservation for handover readiness

**Error Handling:**
- Incomplete deliverables require specific completion actions
- Quality failures need improvement plans with alternative approaches
- Context gaps require reconstruction and validation

---

*These instructions are binding for all modes and must be followed in every task execution. They represent the common foundation for high-quality, consistent work throughout the entire RooCode system with enhanced handover capabilities, artifact management, and specialized working methods.*
