# Global Instructions - Roo Code System

## 1. Core Behavioral Rules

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
   ```

2. **Template-Based Context Transfer:**
   - Use standardized handover templates
   - Efficient context transfer (target: ~400 tokens)
   - Structured information organization
   - Handover quality validation

3. **Chain-of-Thought Documentation:**
   ```markdown
   **Handover Reasoning:**
   - Why this handover is necessary: [Justification]
   - Why this specific target mode: [Mode selection rationale]
   - What the target mode should accomplish: [Expected results]
   - How this fits into the overall workflow: [Workflow integration]
   ```

#### Standard Handover Template
```markdown
## Task: [One-line specific task description]

## Context: [Essential background in 2-3 sentences]

## Files: [Only relevant and required files for this specific task]
- `path/to/primary/file.ext` - Main file to work with
- `path/to/config/file.yml` - Configuration needed
- `path/to/related/component.js` - Related component for context
[Add as many files as actually needed - no artificial limit]

## Expected Output: [Clear deliverable description]

## Result Format Requirements:
Follow the **Structured Result Template** (see Handover Result Standards):
- Task completion summary with quality self-assessment
- Detailed deliverable documentation with validation evidence
- Context preservation for next phase optimization
- Quality validation with metrics and evidence
- Recommendations based on lessons learned

## Constraints: [Critical limitations only]
- Tool restrictions: [If any]
- Dependencies: [If blocking]

## Success Criteria: [How to know it's done]

---
*Autonomous execution required. Use attempt_completion with structured result format if information gaps exist.*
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

**6. Hybrid Coordinated Sequential-Conditional (Adaptive Workflow) ⭐⭐⭐**
```
Team Lead → Technical Architect → Team Lead → [Conditional Branch]
                                            → Backend + Frontend (parallel if independent)
                                            → Full-Stack (sequential if integrated)
         → Team Lead → [Quality Assessment] → Security Engineer (if security-critical)
                                           → QA Engineer (standard path)
         → Team Lead → Code Reviewer
```
- Usage: Complex projects requiring adaptive workflow evolution
- Features: Real-time workflow adaptation, dynamic context accumulation, cross-pattern transitions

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

## 3. Quality Standards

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

## 4. Collaboration Guidelines and Handover Quality Standards

### Enhanced Task Delegation with Handover System
**Mandatory Handover Quality Metrics:**
- **Handover Success Rate**: ≥ 95% successful task delegations (≥ 97% for advanced patterns)
- **Context Completeness**: ≥ 98% complete context transfer (≥ 99% for advanced patterns)
- **Autonomous Execution**: ≥ 90% autonomous execution without queries (≥ 90% for advanced patterns)
- **Quality Score**: ≥ 4.5/5.0 overall handover result quality

**Advanced Pattern Quality Standards:**
- **Coordinated Conditional**: ≥ 97% success rate, intelligent decision accuracy ≥ 95%
- **Hybrid Coordinated Sequential-Conditional**: ≥ 97% success rate, adaptive workflow efficiency ≥ 90%

**Pre-Handover Validation Checklist:**
```yaml
handover_validation:
  ✅ context_completeness: "Complete context available"
  ✅ autonomy_validation: "Autonomous execution possible"
  ✅ tool_compatibility: "Target mode has required tools"
  ✅ template_compliance: "Standard template used"
  ✅ token_limit_respected: "≤ 4000 tokens"
```

**When delegating tasks:**
- **MUST use standardized Handover Templates** for all task delegations
- Provide clear, complete context with all necessary background
- Include all information required for autonomous execution
- Specify expected outcomes and measurable success criteria
- Document assumptions, constraints, and dependencies
- Set realistic timelines and resource requirements
- **Validate handover completeness** before execution
- **Document handover chain** for traceability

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
**Progress Reporting with Handover Metrics:**
- Use attempt_completion when finishing any task
- **Include Handover Performance Report:**
  ```markdown
  ## Handover Performance Report
  **Handover Success:** [Yes/No]
  **Context Quality Score:** [0.0-1.0]
  **Execution Efficiency:** [Excellent/Good/Needs Improvement]
  **Lessons Learned:** [Specific improvements for future handovers]
  ```
- Provide comprehensive summaries of work completed
- Include relevant warnings, recommendations, or next steps
- Document any unresolved issues with suggested solutions
- Reference specific files, functions, or components modified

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

## 7. Result Standards and Quality Framework

### Structured Result Requirements
**All modes MUST use the Structured Result Template for attempt_completion:**

```markdown
## Task Completion Summary
**Task Status:** [Completed|Partially Completed|Failed]
**Completion Timestamp:** [ISO-8601 timestamp]
**Quality Score:** [Self-assessed quality score 1-5]

## Deliverables Provided
**Primary Deliverables:**
- [Deliverable]: [Description and validation evidence]

## Work Accomplished
**Completed Actions:**
- [Action]: [Outcome and quality assessment]

**Technical Decisions Made:**
- [Decision]: [Rationale and impact analysis]

## Quality Validation
**Self-Assessment:**
- [Quality metrics and validation performed]

## Issues and Resolutions
**Issues Encountered:**
- [Issue]: [Description and resolution approach]

## Context for Next Phase
**Key Information:** [Critical information for continuation]
**Recommendations:** [Specific recommendations for optimization]

## Files Modified/Created
**New Files:** `path/to/file.ext` - [Purpose and key features]
**Modified Files:** `path/to/file.ext` - [Changes and rationale]
```

### Quality Metrics Framework
**Quantitative Quality Standards:**
- **Completeness Score:** ≥ 95% (delivered items / requested items)
- **Accuracy Score:** ≥ 98% (correct implementations / total implementations)
- **Efficiency Score:** ≥ 90% (optimal solution characteristics / delivered solution)
- **Context Preservation:** ≥ 98% for coordinated workflows

**Mode-Specific Result Standards:**
- **Code Implementation:** Architecture compliance, test coverage, performance benchmarks
- **Architecture Design:** Stakeholder alignment, implementation guidance, risk assessment
- **Review & QA:** Quality assessment, findings documentation, approval decisions
- **Team Lead Coordination:** Project coordination summary, specialist performance assessment

### Result Validation Requirements
**Automated Validation Checks:**
- Deliverable completeness and format compliance
- Quality gate compliance (coverage, security, performance)
- Context preservation and handover readiness
- File integrity and accessibility verification

**Manual Quality Review:**
- Technical accuracy and business alignment validation
- Maintainability and innovation assessment
- Stakeholder satisfaction and integration compatibility
- Continuous improvement and knowledge capture

### Error Handling and Recovery
**Result Quality Failures:**
- Insufficient quality scores require improvement plans
- Incomplete deliverables need specific completion requirements
- Context preservation failures require reconstruction and validation
- All failures must include recovery actions and alternative approaches

This enhanced result framework ensures complete closed-loop quality assurance for all Roo Code mode operations, complementing the existing handover system with comprehensive result validation and continuous improvement mechanisms.
