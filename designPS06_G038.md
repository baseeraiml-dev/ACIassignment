# Drone Path Planning using A* Search

## 1. Objective
This document describes the A* based drone path planning solution submitted by Group G038 for PS06. The objective is to compute a valid route from a start cell to a goal cell on a binary terrain grid where `1` represents a flyable cell and `0` represents an obstacle.

The implementation supports movement in eight directions: north, south, east, west, north-east, north-west, south-east, and south-west.

## 2. Input and Output Format
The notebook accepts three inputs:

- `terrain`: a 2D binary matrix
- `start`: starting coordinate as `(row, col)`
- `end`: destination coordinate as `(row, col)`

The generated output is a path represented as an ordered list of coordinate pairs from start to goal. The notebook reports two paths:

- path using Euclidean heuristic
- path using obstacle-aware heuristic

## 3. Core Data Structures
The A* implementation uses the following structures:

- `Node` class storing `position`, `g`, `h`, `f`, and `parent`
- min-heap priority queue for the open list
- set for the closed list
- dictionary mapping coordinates to `Node` instances for fast updates

The `Node` class also defines deterministic tie-breaking using `(f, h, position)` so that repeated executions produce stable output.

## 4. Algorithm Design
The solution follows the standard A* search process.

1. Validate the terrain, start position, and goal position.
2. Create the start node with `g = 0`, compute its heuristic, and push it into the open list.
3. Repeatedly pop the node with the minimum `f = g + h` from the heap.
4. If the goal is reached, reconstruct the path by following parent pointers.
5. Otherwise, generate all valid 8-direction neighbors.
6. For each neighbor, compute a tentative path cost and update the node only if the new path is better.
7. Continue until the goal is found or the open list becomes empty.

The path reconstruction step traces parents from the goal node back to the start and reverses the collected sequence.

## 5. Heuristic Functions
### 5.1 Euclidean Heuristic
The first heuristic estimates straight-line distance to the goal:

$$
h(n) = \sqrt{(x_g - x_n)^2 + (y_g - y_n)^2}
$$

This heuristic biases the search toward shorter routes.

### 5.2 Obstacle-Aware Heuristic
The second heuristic adds a penalty based on nearby obstacles:

$$
h'(n) = h(n) + \alpha \cdot O(n)
$$

where:

- $h(n)$ is the Euclidean distance
- $O(n)$ is the number of blocked cells in the surrounding $3 \times 3$ neighborhood
- $\alpha = 0.30$

This heuristic prefers positions with more open space around them, which can support safer navigation near cluttered regions.

## 6. Input Validation and Error Handling
The notebook includes explicit validation before running the search:

- empty terrain is rejected
- start coordinates must lie inside the grid
- goal coordinates must lie inside the grid
- start cell must be flyable
- goal cell must be flyable
- malformed input file lines raise a `ValueError`

These checks prevent invalid configurations from entering the search phase.

## 7. File-Based Execution
In addition to built-in test cases, the notebook reads assignment input from `inputPSXX.txt` and writes the computed result to `outputPSXX.txt`.

The parsing logic reads key-value pairs for `terrain`, `start`, and `end` using `ast.literal_eval`, which safely converts the textual representation into Python objects.

## 8. Test Cases and Observed Results
### Test Case 1
Grid size: `7 x 7`  
Start: `(0, 0)`  
Goal: `(6, 6)`

Observed Euclidean path:

```text
[(0, 0), (1, 0), (2, 1), (3, 1), (4, 2), (5, 3), (5, 4), (6, 5), (6, 6)]
```

Observed obstacle-aware path:

```text
[(0, 0), (1, 0), (2, 1), (3, 1), (4, 2), (5, 3), (5, 4), (6, 5), (6, 6)]
```

### Test Case 2
Grid size: `6 x 6`  
Start: `(0, 0)`  
Goal: `(5, 5)`

Observed Euclidean path:

```text
[(0, 0), (0, 1), (1, 2), (2, 3), (3, 4), (4, 5), (5, 5)]
```

Observed obstacle-aware path:

```text
[(0, 0), (0, 1), (1, 2), (2, 3), (3, 4), (4, 5), (5, 5)]
```

For both provided test cases, the two heuristics produce the same final route. This indicates that the obstacle penalty does not alter the optimal expansion order enough to change the selected path for these grids.

## 9. Complexity Analysis
Let $V$ be the number of flyable cells and $E$ be the number of valid neighbor links.

- Time complexity: $O((V + E) \log V)$ because heap insertion and removal dominate the search
- Space complexity: $O(V)$ for node storage, heap contents, closed set, and parent tracking

Since each grid cell has at most eight outgoing moves, the graph remains sparse in practice.

## 10. Alternate Modeling Approach
An alternate approach is to incorporate obstacle proximity into the path cost instead of only into the heuristic. In that model:

- open cells keep a base traversal cost
- cells near obstacles receive an additional movement penalty

This converts the problem from shortest geometric path to risk-aware path planning by objective design. The tradeoff is that the search may expand more nodes because effective path costs become more varied.

## 11. Conclusion
The submitted solution implements A* search correctly for 8-direction drone navigation on obstacle grids. It includes two heuristics, deterministic tie-breaking, input validation, built-in test execution, and file-based I/O for assignment submission. The observed outputs confirm that valid routes are produced for the supplied test cases and for the assignment input file.

Final deliverable name: `designPS06_G038.pdf`
