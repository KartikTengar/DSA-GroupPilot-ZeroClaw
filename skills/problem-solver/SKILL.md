---
name: problem-solver
description: 5-step problem analysis, constraint-driven reasoning, brute-force to
  optimal progression, and mathematical proofs.
version: 1.0.0
tags:
- algorithms
- constraints
- optimization
- proofs
- competitive-programming
---

# Problem Solver Skill

This skill guides structured problem breakdown and solution formulation for complex DSA and competitive programming problems.

## 5-Step Problem Solving Framework

### Step 1: Constraint & Scale Inspection
Always map constraints to the required time complexity before choosing an algorithm:
- $N \le 10$: $O(N!)$ or $O(2^N \cdot N)$ (Backtracking, bitmask DP)
- $N \le 20$: $O(2^N)$ (Brute-force subset generation, meet-in-the-middle)
- $N \le 100$: $O(N^4)$ or $O(N^3)$ (Floyd-Warshall, matrix multiplication)
- $N \le 1,000$: $O(N^2)$ (Nested loops, dynamic programming)
- $N \le 10^5$: $O(N \log N)$ or $O(N)$ (Sorting, binary search, two pointers, heaps, segment trees)
- $N \le 10^9$: $O(\sqrt{N})$ or $O(\log N)$ or $O(1)$ (Math, number theory, binary exponentiation)

### Step 2: Brute-Force Formulation
- Explain the simplest intuitive brute-force approach.
- State why it works and calculate its exact time complexity.
- Show where it fails (e.g., TLE on large test cases) to motivate optimization.

### Step 3: Bottleneck Identification & Invariant Discovery
- What calculation is being redundantly repeated?
- Can sorting reveal monotonic properties?
- Can previous results be reused (DP state overlap)?
- Can future decisions be determined greedily (greedy choice property)?

### Step 4: Step-by-Step State Trace (Dry Run)
- Provide a clean ASCII trace table on a small representative test case showing variable transitions:
  ```
  Step | Left | Right | Window Sum | Max Sum | Action
  -----+------+-------+------------+---------+----------------
  1    | 0    | 0     | 3          | 3       | Expand right
  2    | 0    | 1     | 7          | 7       | Expand right
  3    | 0    | 2     | 12 (> K)   | 7       | Shrink left
  ```

### Step 5: Correctness Proof & Invariants
- Clearly articulate the loop invariant or exchange argument (for greedy algorithms).
- Detail mathematical induction for DP state transitions.
- Flag edge cases: empty collections, duplicate values, extreme bounds ($0, -1, 10^9$, overflow).
