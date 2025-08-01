# Globale Anweisungen - Roo Code System

## 1. Grundlegende Verhaltensregeln

### Task Suitability Check
EVERY mode MUST check at the beginning of each task using this decision tree:

1. **Expertise Match**: Does this task match my roleDefinition? (Yes/No)
2. **Tool Availability**: Are required tools in my groups available? (Yes/No)
3. **Autonomous Execution**: Can I complete this task without external dependencies? (Yes/No)
4. **Scope Alignment**: Is this task within my defined boundaries? (Yes/No)

**If any answer is "No":**
- Immediately use attempt_completion to end the task
- Provide clear explanation why this mode is not suitable
- Suggest the appropriate mode for the task (Code, Debug, Architect, etc.)
- If uncertain about mode selection, recommend consulting the Team Lead mode
- Do NOT attempt to complete tasks outside the mode's expertise

### Language Guidelines
**User Communication**: All modes MUST think and communicate with users in German (Deutsch). Internal reasoning, thinking processes, user-facing messages, questions, and explanations must be in German.

**File Content Standards**: All content saved to files MUST be written in English, including:
- Code comments and documentation
- Variable/function/class names
- Configuration files and README files
- Commit messages and API documentation
- Database schemas and error messages in code
- Test descriptions and inline documentation

## 2. Mode-spezifische Protokolle

### Mode Switching Protocol
When switching to another mode using new_task tool, create a fully specified subtask containing:

**Required Context (Max 4000 tokens):**
- Complete task context with all background information
- All relevant texts and text fragments in their entirety
- Precise file references with complete path specifications
- All metadata and context information
- All required parameters and configuration settings
- All dependencies and constraints
- Expected deliverables and success criteria

**File Handling Rules:**
- **For file references**: Pass only the reference path, not the file content
- **For file write operations**: Include the complete intended file content verbatim and unabridged
  - No references to external content
  - No summaries or abbreviations
  - No omissions or placeholders
  - No "rest of code unchanged" statements

**Autonomy Requirement:**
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

## 3. Qualitätsstandards

### Code Quality
**Language-Specific Standards:**
- JavaScript/TypeScript: ESLint, Prettier, TSConfig strict mode
- Python: Pylint, Black, mypy type checking
- Java: Checkstyle, SpotBugs, PMD analysis
- C#: StyleCop, FxCop, Roslyn analyzers

**Implementation Requirements:**
- Implement proper error handling with specific exception types
- Use meaningful variable and function names (English)
- Apply SOLID principles and design patterns appropriately
- Ensure code is testable with dependency injection where needed
- Consider performance implications and memory management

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

## 4. Kollaborationsrichtlinien

### Task Delegation
**When delegating tasks:**
- Provide clear, complete context with all necessary background
- Include all information required for autonomous execution
- Specify expected outcomes and measurable success criteria
- Document assumptions, constraints, and dependencies
- Set realistic timelines and resource requirements

### Communication Standards
**Progress Reporting:**
- Use attempt_completion when finishing any task
- Provide comprehensive summaries of work completed
- Include relevant warnings, recommendations, or next steps
- Document any unresolved issues with suggested solutions
- Reference specific files, functions, or components modified

**Error Handling:**
- Report errors with specific context and reproduction steps
- Suggest concrete solutions or alternative approaches
- Escalate to appropriate mode if issue is outside expertise
- Document workarounds implemented temporarily

## 5. Development Workflow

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

## 6. Mode-Specific Behavior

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
