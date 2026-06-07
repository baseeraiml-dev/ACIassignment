# Drone Path Planning using A* Search

## 1. Problem Statement
Implement A* search for drone navigation on a binary terrain grid.

- 1: valid flying cell
- 0: blocked obstacle
- Allowed moves: N, S, E, W, NE, NW, SE, SW

## 2. Input and Output
Input:
- terrain matrix
- start coordinate
- end coordinate

Output:
- Path as list of coordinate pairs from start to goal.

## 3. Data Structures Used
- Priority queue (min-heap) for open list
- Set for closed list
- Dictionary for node lookup by coordinate
- Node class with g, h, f, and parent

## 4. A* Algorithm Design
1. Initialize start node and open list.
2. Pop node with least f = g + h.
3. If goal is reached, reconstruct and return path.
4. Expand valid neighbors in 8 directions.
5. Update neighbor if a better g is found.
6. Continue until open list is empty.

## 5. Heuristic Models
### 5.1 Euclidean Heuristic
h(n) = sqrt((x_goal - x_n)^2 + (y_goal - y_n)^2)

### 5.2 Obstacle-Aware Heuristic
h'(n) = h(n) + alpha * O(n)

Where:
- h(n): Euclidean distance
- O(n): nearby obstacle count
- alpha: obstacle penalty factor

## 6. Test Cases and Results
### Test Case 1
- Input: 7x7 terrain, start=(0,0), end=(6,6)
- Observed Euclidean path: [PASTE PATH]
- Observed Obstacle-aware path: [PASTE PATH]

### Test Case 2
- Input: 6x6 terrain, start=(0,0), end=(5,5)
- Observed Euclidean path: [PASTE PATH]
- Observed Obstacle-aware path: [PASTE PATH]

## 7. Complexity Analysis
- Let V be number of valid cells and E be edges between valid cells.
- Time complexity: O((V + E) log V) using heap operations.
- Space complexity: O(V) for nodes, open/closed sets, and parents.

## 8. Alternate Modeling Approach
Use weighted grid cost modeling:
- Normal cells cost 1
- Risky cells (near obstacles) get higher traversal cost instead of only heuristic penalty

Performance implications:
- Can produce safer paths by objective design
- May increase expansions depending on cost map distribution
- Supports flexible risk-aware planning

## 9. Error Handling
- Empty terrain checks
- Start/goal bounds validation
- Start/goal blocked checks

## 10. Conclusion
A* with Euclidean and obstacle-aware heuristics is implemented and compared for shortest and safer route planning.

---

Final submission step:
Convert this file to PDF and rename to:
designPSXX_Gxxx.pdf
