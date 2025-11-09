/*
Problem Statement:
------------------
LeetCode 178: Rank Scores

You are given a table 'Scores' with columns:
  - id (int)
  - score (decimal)

Each row stores a player’s score.  
You need to rank the scores in descending order:
  - Highest score gets rank 1.
  - Equal scores share the same rank.
  - Ranks must be consecutive (no gaps).

Example:
Input:
+----+-------+
| id | score |
+----+-------+
| 1  | 3.65  |
| 2  | 3.65  |
| 3  | 4.00  |
| 4  | 3.85  |
+----+-------+

Output:
+-------+------+
| score | rank |
+-------+------+
| 4.00  | 1    |
| 3.85  | 2    |
| 3.65  | 3    |
+-------+------+

Concept:
--------
🔹 DENSE_RANK() is a window function in SQL used to assign ranks to rows within a result set.

🔸 Syntax:
    DENSE_RANK() OVER (ORDER BY column_name [ASC|DESC])

🔸 How it works:
   - Rows are ordered based on the specified column(s).
   - Equal values receive the same rank.
   - The next rank value increases by 1, *without gaps* in ranking numbers.

🔸 Difference between RANK() and DENSE_RANK():
   RANK() → Skips ranks when there are ties.
   DENSE_RANK() → Does NOT skip ranks after ties.

Example:
Scores:  [100, 90, 90, 80]
RANK() → [1, 2, 2, 4]
DENSE_RANK() → [1, 2, 2, 3]

Time Complexity: O(n log n)  (due to sorting in ORDER BY)
Space Complexity: O(1)
*/

SELECT 
    score,
    DENSE_RANK() OVER (ORDER BY score DESC) AS 'rank'
FROM Scores;
