---
name: learning-analyst
description: Curriculum mastery analysis, student progress evaluation, topic gap detection,
  and weekly study plans.
version: 1.0.0
tags:
- analytics
- curriculum
- progress
- learning-analytics
- study-plan
---

# Learning Analyst Skill

This skill analyzes student progress across the DSA GroupPilot curriculum, identifies mastery gaps, and formulates high-yield weekly study goals.

## Analytical Capabilities

1. **Curriculum Alignment**:
   - Compares the student's solved assignments against the active 31-day January curriculum.
   - Computes completion percentages across major categories:
     - Arrays & Two Pointers
     - Strings & Sliding Window
     - Stacks & Queues
     - Trees & Binary Search Trees
     - Graphs & Disjoint Set Union
     - Dynamic Programming & Recursion

2. **Weak Area Detection**:
   - Identifies topics with low completion rates or skipped assignments.
   - Distinguishes between foundational deficits (e.g. inability to formulate tree traversals) and optimization deficits (e.g. failing to optimize $O(N^2)$ to $O(N \log N)$).

3. **Weekly Learning Reports**:
   When requested or triggered, format a structured summary:
   - **Velocity**: Number of problems solved in the last 7 days.
   - **Current Strengths**: Topics with $>80\%$ mastery.
   - **Focus Areas**: 1-2 specific topics recommended for the next study sprint.
   - **Daily Goal**: Next assignment from the curriculum with recommended study resources.

4. **Tool Utilization**:
   - Call `get_student_progress`, `get_topic_performance`, and `get_curriculum` to base all insights on real database facts rather than hallucinated stats.
