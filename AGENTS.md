# AGENTS.md - Agentic Development Guide

This document outlines the agentic development process used in this NestJS + React + PostgreSQL project, demonstrating how AI agents can accelerate development workflows.

## What is Agentic Development?

Agentic development leverages AI agents to perform complex development tasks autonomously, including:
- Code analysis and refactoring
- Dependency management
- Configuration updates
- Testing and validation
- Documentation generation

## Dev Environment Tips

- Use `make help` to see all available commands for this Docker-based project
- Use `make shell [service]` to jump into a specific service container (backend|frontend|postgres)
- Run `make install [service]` to install dependencies for a specific service
- Use `make build` to build all Docker images before starting services
- Use `make setup` for complete development environment setup (build + install + start)
- Check the `docker-compose.yml` to understand service configurations and ports
- Backend runs on port 3000, Frontend on port 3001, PostgreSQL on port 5432
- Use `make status` to check if all services are running properly

## Testing Instructions

- Find the test configuration in each service's `package.json` and test files
- Run `make test all` to run every test for all services (backend + frontend)
- Run `make test [service]` to run tests for a specific service (backend|frontend)
- From within a service container, you can call `npm test` directly
- Use `make test-watch [service]` for continuous testing during development
- To focus on specific tests, use Vitest patterns: `npm test -- -t "<test name>"`
- Fix any test or type errors until the whole suite is green
- After moving files or changing imports, run `make test [service]` to ensure tests still pass
- Add or update tests for the code you change, even if nobody asked
- Use `make test-coverage [service]` to generate coverage reports

## PR Instructions

- Title format: `[<service>] <Title>` (e.g., `[frontend] Add user authentication`)
- Always run `make test all` before committing
- Ensure all services are running with `make status`
- Check logs with `make logs [service]` if there are issues
- Update this AGENTS.md file to document any new development patterns

## Recent Agentic Development Sessions

### Session 1: React to Vite Migration

**Task**: Convert React frontend from Create React App to Vite for improved performance

**Results**:
- **100x faster startup**: 30 seconds → 111ms
- **Instant HMR**: Hot module replacement vs full page reload
- **Optimized builds**: Rollup vs Webpack
- **Clean test output**: Fixed Vitest watch mode issues

**Key Changes**:
- Updated `frontend/package.json` with Vite dependencies
- Created `vite.config.ts` with Docker-optimized settings
- Moved `index.html` to root and updated for Vite
- Updated `frontend/Dockerfile` to use Vite dev server

### Session 2: Comprehensive Test Suite Creation

**Task**: Create basic test cases for both frontend and backend

**Results**:
- **Frontend**: 8 tests passing with 77% coverage
- **Backend**: 13 tests passing with 51% coverage
- **Integration**: End-to-end API testing
- **Makefile**: Added test commands for easy execution

**Key Changes**:
- Created `frontend/src/App.test.tsx` with React Testing Library
- Created backend unit tests for controllers and services
- Added `vitest.config.ts` and Jest configuration
- Updated Makefile with test commands

## Agent Capabilities Demonstrated

1. **Code Analysis**: Understanding existing codebase structure
2. **Dependency Management**: Adding/removing packages with version compatibility
3. **Configuration**: Creating complex config files with proper settings
4. **File Management**: Moving and updating files across directory structure
5. **Docker Integration**: Maintaining containerized development environment
6. **Testing**: Validating changes through build and runtime checks
7. **Documentation**: Generating comprehensive change documentation

## Best Practices for Agentic Development

### ✅ **Do**
- Provide clear, specific instructions
- Let the agent analyze before making changes
- Use existing tooling (Makefile, Docker) when available
- Verify each major step with logs/status checks
- Document the process for future reference

### ❌ **Don't**
- Make assumptions about the agent's understanding
- Skip validation steps
- Ignore error messages or warnings
- Rush through complex migrations
- Forget to test the final result

## Future Agentic Development Opportunities

1. **Backend Optimization**: Database query optimization, caching strategies
2. **Security Hardening**: Dependency vulnerability scanning, security headers
3. **Performance Monitoring**: APM setup, logging improvements
4. **CI/CD Pipeline**: GitHub Actions, automated deployments
5. **API Documentation**: OpenAPI/Swagger integration
6. **Database Migrations**: TypeORM migration automation

## Quick Reference Commands

```bash
# Development
make setup              # Complete environment setup
make build              # Build all services
make up                 # Start all services
make status             # Check service status

# Testing
make test all           # Run all tests
make test frontend      # Frontend tests only
make test backend       # Backend tests only
make test-coverage all  # Generate coverage reports

# Development Tools
make shell frontend     # Open frontend container shell
make logs backend       # View backend logs
make install frontend   # Install frontend dependencies
```

---

*This document tracks agentic development sessions for the NestJS + React + PostgreSQL project. Each session demonstrates AI-assisted development capabilities and best practices.*
