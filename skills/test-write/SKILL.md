---
name: test-write
version: 1.0.0
description: "Write tests for a codebase — unit tests, integration tests, and end-to-end tests. Use for: write tests, add tests, test coverage, unit test, integration test, test my code, testing strategy."
allowed-tools:
  - Read
  - Write
  - Edit
  - Bash
triggers:
  - test-write
  - write tests
  - add tests
  - test coverage
  - unit test
  - integration test
  - test my code
  - testing strategy
---

## Purpose

Write meaningful tests for a codebase. Focus on tests that catch real bugs, not tests that just increase coverage numbers. Produce tests that are readable, fast, and reliable.

---

## Step 1 — Read context

```bash
cat .claude/context/tech-decisions.md 2>/dev/null
cat .claude/context/founder-profile.md 2>/dev/null
# Check existing test setup
find . -name "pytest.ini" -o -name "jest.config.*" -o -name "vitest.config.*" -o -name "*.test.ts" -o -name "*_test.py" -o -name "test_*.py" 2>/dev/null | grep -v node_modules | head -10
# Check test runner
[ -f "package.json" ] && grep -E '"test"' package.json
[ -f "pyproject.toml" ] && grep -A3 "\[tool.pytest" pyproject.toml 2>/dev/null
```

---

## Step 2 — Assess current test state

```bash
# Count existing tests
find . -name "*.test.ts" -o -name "*.test.tsx" -o -name "*.spec.ts" -o -name "*_test.py" -o -name "test_*.py" 2>/dev/null | grep -v node_modules | grep -v __pycache__ | wc -l

# Check coverage if configured
# Python
python -m pytest --collect-only 2>/dev/null | tail -3
# Node
npx jest --listTests 2>/dev/null | wc -l
```

---

## Step 3 — Identify what to test

Priority order:
1. **Business logic** — calculations, validations, state transitions
2. **API endpoints** — request/response, auth, error cases
3. **Data access** — queries return correct data, writes persist
4. **Critical user flows** — sign up, payment, core action
5. **Edge cases from bugs** — test for things that have broken before

**Do not prioritize:**
- Pure UI rendering tests (fragile, low value)
- Tests that just check the type system works
- Tests that mock everything they depend on

---

## Step 4 — Write tests

### Python (pytest) pattern

```python
# tests/test_[feature].py

import pytest
from [app] import [function_to_test]

class TestFeatureName:
    def test_happy_path(self):
        # Arrange
        [setup]
        
        # Act
        result = [function_under_test]([inputs])
        
        # Assert
        assert result == [expected]
    
    def test_edge_case(self):
        # Test boundary condition or error case
        with pytest.raises(ValueError, match="[expected message]"):
            [function_under_test]([bad_input])
    
    def test_empty_input(self):
        result = [function_under_test]([])
        assert result == [expected_for_empty]
```

### TypeScript / Node (vitest or jest) pattern

```typescript
// tests/[feature].test.ts

import { describe, it, expect, beforeEach } from 'vitest'
import { functionToTest } from '../src/[module]'

describe('[Feature Name]', () => {
  it('should [expected behavior]', () => {
    // Arrange
    const input = [test_value]
    
    // Act
    const result = functionToTest(input)
    
    // Assert
    expect(result).toEqual([expected])
  })
  
  it('should handle [edge case]', () => {
    expect(() => functionToTest([invalid])).toThrow('[expected message]')
  })
})
```

### API integration tests (Python + FastAPI)

```python
# tests/test_api_[resource].py
from fastapi.testclient import TestClient
from app.main import app

client = TestClient(app)

def test_create_resource_success():
    response = client.post(
        "/api/v1/resources",
        json={"name": "test"},
        headers={"Authorization": "Bearer test-token"}
    )
    assert response.status_code == 201
    assert response.json()["name"] == "test"

def test_create_resource_requires_auth():
    response = client.post("/api/v1/resources", json={"name": "test"})
    assert response.status_code == 401

def test_create_resource_validates_input():
    response = client.post(
        "/api/v1/resources",
        json={},  # missing required field
        headers={"Authorization": "Bearer test-token"}
    )
    assert response.status_code == 400
```

---

## Step 5 — Run and verify

```bash
# Python
python -m pytest tests/ -v

# Node
npm test
# or
npx vitest run
# or
npx jest
```

Fix any failures before reporting the tests as complete.

---

## Step 6 — Output summary

```markdown
## Tests Written

### Coverage Added
| Module / Feature | Tests Added | Cases Covered |
|---|---|---|
| [Module] | [N] | [Happy path, edge cases, error cases] |

### How to Run
```bash
[command to run tests]
```

### Test Strategy Notes
- [What was tested and why]
- [What was explicitly not tested and why]

### Gaps Remaining
- [Area that still needs tests]
```

---

## Constraints

- **Tests must pass before you're done.** Run them and fix failures.
- **Avoid testing implementation details.** Test behavior, not internal mechanics.
- **One assertion concept per test** — keep tests small and focused.
- **Avoid sleep/delays in tests** — use mocking or synchronous equivalents.
- **Do not use production databases or external APIs in unit tests.** Use fixtures, fakes, or test databases.
