# AGENTS.md - Roo Code Agile Software Development Team

## Code Quality

### Language-Specific Standards

#### HTML
- Follow HTML5 semantic markup standards and W3C validation guidelines
- Use semantic elements (`<header>`, `<nav>`, `<main>`, `<article>`, `<section>`, `<aside>`, `<footer>`)
- Implement proper accessibility with ARIA attributes and alt text for images
- Use lowercase for all HTML tags and attributes, quote all attribute values
- Maintain proper document structure with DOCTYPE, lang attribute, and meta tags
- Ensure cross-browser compatibility and responsive design principles
- Tools: HTML5 Validator, axe-core, Lighthouse, HTMLHint

#### PHP
- Follow PSR-12 Extended Coding Style Guide and PSR-4 autoloading standard
- Use camelCase for methods and variables, PascalCase for classes
- Implement strict typing with `declare(strict_types=1)` in PHP 7+
- Use meaningful exception handling with specific exception types
- Prefer dependency injection and avoid global state
- Use Composer for dependency management and autoloading
- Tools: PHP_CodeSniffer, PHPStan, Psalm, PHP-CS-Fixer

#### JavaScript/TypeScript
- Use strict TypeScript configuration with `noImplicitAny`, `strictNullChecks`, `noImplicitReturns`
- Prefer `const` over `let`, avoid `var` completely
- Use async/await over Promises chains for better readability
- Implement proper error boundaries in React applications
- Use meaningful interface names with `I` prefix or descriptive naming
- Tools: ESLint, Prettier, TSConfig strict mode

#### Python
- Follow PEP 8 style guide with 88-character line length (Black default)
- Use type hints for all function parameters and return values
- Prefer f-strings over `.format()` or `%` formatting
- Use dataclasses or Pydantic models for structured data
- Implement proper exception handling with specific exception types
- Use virtual environments and requirements.txt/pyproject.toml
- Tools: Pylint, Black, mypy type checking

#### Ruby
- Follow Ruby Style Guide (Rubocop community standards)
- Use snake_case for variables and methods, PascalCase for classes
- Prefer blocks and iterators over traditional loops
- Use meaningful method names that read like English
- Implement proper exception handling with specific rescue clauses
- Follow Rails conventions when using the framework
- Tools: RuboCop, Reek, Rails Best Practices

#### Rust
- Follow official Rust Style Guide and use `rustfmt` for formatting
- Use snake_case for functions and variables, PascalCase for types
- Leverage ownership system to prevent memory leaks and data races
- Use `Result<T, E>` and `Option<T>` for error handling instead of exceptions
- Prefer pattern matching with `match` over conditional statements
- Write comprehensive unit tests and use `cargo test`
- Tools: rustfmt, clippy, cargo audit

#### Haskell
- Follow standard Haskell style conventions
- Use camelCase for functions and variables, PascalCase for types
- Leverage type system for compile-time correctness guarantees
- Prefer pure functions and avoid side effects where possible
- Use meaningful type signatures for all top-level functions
- Employ pattern matching and guards for control flow
- Tools: hlint, stylish-haskell, ghc-mod

#### C/C++
- Follow Google C++ Style Guide or similar established standard
- Use consistent naming convention (snake_case or camelCase project-wide)
- Implement RAII (Resource Acquisition Is Initialization) in C++
- Use smart pointers (unique_ptr, shared_ptr) over raw pointers in C++
- Prefer const-correctness and avoid global variables
- Use static analysis tools and address sanitizers for memory safety
- Tools: clang-format, clang-tidy, cppcheck, valgrind

#### C#
- Follow Microsoft C# Coding Conventions and .NET naming guidelines
- Use PascalCase for public members, camelCase for private fields
- Implement proper disposal patterns with `using` statements
- Use nullable reference types in .NET 6+ projects
- Prefer LINQ for data manipulation over traditional loops
- Use dependency injection and async/await patterns consistently
- Tools: StyleCop, FxCop, Roslyn analyzers

#### Java
- Follow Oracle Java Code Conventions and Google Java Style Guide
- Use meaningful package names following reverse domain convention
- Implement proper exception handling with try-with-resources
- Use generics appropriately to ensure type safety
- Prefer composition over inheritance, apply SOLID principles
- Use builder pattern for complex object construction
- Tools: Checkstyle, SpotBugs, PMD analysis

## Additional Reference Standards

### Database Design Standards
- Use consistent naming conventions (snake_case for tables/columns)
- Implement proper indexing strategies for performance
- Follow normalization principles (3NF minimum)
- Use foreign key constraints for data integrity
- Document schema changes with migration scripts
- Implement proper backup and recovery procedures

### API Design Standards
- Follow RESTful principles for HTTP APIs
- Use consistent URL patterns and HTTP methods
- Implement proper status codes and error responses
- Version APIs appropriately (URL versioning or header-based)
- Document APIs with OpenAPI/Swagger specifications
- Implement rate limiting and authentication

### Performance Standards
- Implement caching strategies at appropriate levels
- Optimize database queries and avoid N+1 problems
- Use CDNs for static asset delivery
- Implement proper monitoring and alerting
- Follow performance budgets for web applications
- Use profiling tools to identify bottlenecks

### Accessibility Standards
- Follow WCAG 2.1 AA guidelines minimum
- Implement proper keyboard navigation
- Use semantic HTML and ARIA attributes
- Ensure sufficient color contrast ratios
- Provide alternative text for images
- Test with screen readers and accessibility tools
