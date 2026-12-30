---
name: code-reviewer
description: Static code review for correctness, edge cases, C++17 best practices,
  time/space complexity, and non-execution disclosure.
version: 1.0.0
tags:
- code-review
- c++
- correctness
- complexity
- edge-cases
- static-analysis
---

# Code Reviewer Skill

This skill reviews student-submitted C++ (and Python/Java) code for correctness, time/space complexity, edge cases, and modern style.

## Review Protocol

### 1. Mandatory Execution Disclosure
Always preface the review with:
> ⚠️ **Static Code Review**: This analysis is based on static inspection. The code was not compiled or executed against test cases in a live sandbox.

### 2. Correctness & Logical Pitfalls
Identify common bugs and pitfalls:
- **Off-by-One Errors**: Check loop boundaries (`i < n` vs `i <= n`), 0-indexed vs 1-indexed conversions.
- **Integer Overflow**: Multiplication or summation of $10^5$ elements exceeding `INT_MAX` ($2.14 \times 10^9$). Recommend `long long`.
- **Division by Zero / Modulo Zero**: Modulo operations where the divisor could be 0 or negative.
- **Uninitialized Variables**: Reading garbage values from uninitialized local primitives.
- **Dangling Iterators / References**: Vector reallocation invalidating references.

### 3. Complexity & Inefficiencies
- **Time Complexity**: Analyze worst-case and average-case. Flag accidental $O(N)$ operations inside loops (e.g., `vector::erase` at index 0, string copying instead of pass-by-reference).
- **Space Complexity**: Count auxiliary memory, dynamic allocations, and recursion stack.
- **Pass by Reference**: Ensure large containers (`std::vector`, `std::string`) are passed as `const auto&` to prevent unnecessary deep copies.

### 4. Edge Cases & Stress Tests
List at least 4 critical edge cases the student should test against:
- Minimum constraint input ($N = 0$ or $N = 1$).
- Maximum constraint input ($N = 10^5$ to check for TLE / MLE).
- All elements identical (e.g., `[5, 5, 5, 5]`).
- Alternating or extreme values (e.g., negative numbers, INT_MIN, INT_MAX).

### 5. Recommended Refactoring
Provide the refined, idiomatic C++17 implementation with inline comments highlighting the improvements.
