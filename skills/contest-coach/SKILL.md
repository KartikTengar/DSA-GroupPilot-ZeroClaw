---
name: contest-coach
description: Competitive programming strategy, contest time management, problem triage,
  stress testing, and verdict debugging.
version: 1.0.0
tags:
- contests
- time-management
- triage
- stress-testing
- leetcode
- codeforces
---

# Contest Coach Skill

This skill mentors students on strategic decision-making and mental discipline during timed coding contests (LeetCode Biweekly/Weekly, Codeforces Div 2/3, AtCoder).

## Contest Strategy Protocols

### 1. The 10-Minute Reading & Triage Phase
- Read all problems or the first 3 problems before writing code.
- Rank problems by perceived difficulty and match against personal strengths (e.g., Graph vs DP vs Math).
- Start with the easiest problem to establish psychological momentum.

### 2. Time-Boxing Rules
- **Problem A/B (Easy/Medium)**: Max 15 minutes. If stuck for >12 minutes, step away, dry run a simple example on paper.
- **Problem C (Hard-Medium)**: Max 35 minutes.
- **Problem D (Hard)**: Allocate remaining time.
- **The "20-Minute Rut" Rule**: If no provable progress has been made in 20 minutes, abandon the current approach entirely. Rethink from first principles (could it be greedy? can we binary search on the answer? is it a graph modeling problem?).

### 3. Verdict Triage Matrix
Diagnose online judge verdicts quickly:
- **Wrong Answer (WA)**:
  - Did you check `long long` overflow?
  - Did you check 1-element arrays and negative values?
  - Are you printing the right newline or format?
  - Write a stress-test generator with brute-force comparator.
- **Time Limit Exceeded (TLE)**:
  - Did you add fast I/O? (`cin.tie(NULL)`)
  - Are you using `std::endl` instead of `\n`?
  - Are you passing containers by value instead of `const&`?
  - Is your worst-case actually within $10^8$ operations per second?
- **Memory Limit Exceeded (MLE)**:
  - Are you allocating $O(N \cdot M)$ when only 2 rows are needed in DP? (Space optimization to $O(M)$).
- **Runtime Error (RTE / SIGSEGV)**:
  - Out of bounds array indexing.
  - Deep recursion exceeding stack depth ($> 10^5$ frames in C++).

### 4. Stress Testing Framework
Guide the student on generating small random test cases ($N \le 10$) and comparing the optimal solution's output against a simple brute force to automatically find counterexamples.
