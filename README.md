# Blocks World

A Java implementation of automated planning, constraint satisfaction and data mining algorithms applied to the Blocks World problem.

Blocks World is a classical artificial intelligence problem in which blocks must be manipulated to reach a target configuration while respecting a set of constraints.

The project implements reusable algorithms and data structures independently of the Blocks World domain, then applies them through command-line demonstrations and graphical simulations.

## Features

### Modelling

- Variables and finite domains
- Boolean variables
- Unary constraints, difference constraints and logical implications
- Representation of blocks, stacks, states and actions
- Structural, regularity and growth constraints

### Automated Planning

- Depth-First Search (DFS)
- Breadth-First Search (BFS)
- Dijkstra's algorithm
- A* search
- Custom heuristics based on misplaced blocks and estimated movements

### Constraint Satisfaction

- Backtracking
- Arc consistency
- Maintaining Arc Consistency (MAC)
- Heuristic-based MAC
- Variable and value selection heuristics

### Data Mining

- Boolean transaction databases
- Frequent itemset extraction using Apriori
- Association rule mining
- Frequency and confidence-based filtering

## Build

Requirements:

- Java Development Kit (JDK)
- GNU Make

From the repository root:

```bash
make
```

The core project and its standalone demonstrations compile without external libraries.

To remove compiled files:

```bash
make clean
```

## Command-Line Demonstrations

The following demonstrations are available without external dependencies. Each Makefile target provides default parameters that can be overridden.

### Model exploration

Display the variables, constraints or actions associated with a Blocks World configuration.

```bash
make model
```

For a custom configuration:

```bash
make model MODEL_ARGS="5 3 5"
```

Parameters: number of blocks, number of stacks, model component.

| Value | Model component |
|---|---|
| 1 | Variables |
| 2 | Basic constraints |
| 3 | Regularity constraints |
| 4 | Growth constraints |
| 5 | Actions |

### Constraint verification

Generate a random configuration and evaluate whether it satisfies different sets of constraints.

```bash
make modelling
make modelling MODELLING_ARGS="5 3"
```

Parameters: number of blocks, number of stacks.

### Planning

Compute a sequence of actions between an initial and a target configuration inspired by the Towers of Hanoi problem.

The demonstration reports execution time, explored nodes and the resulting plan.

```bash
make planning
make planning PLANNING_ARGS="4 3 6"
```

Parameters: number of blocks, number of stacks, planner.

| Value | Planner |
|---|---|
| 1 | DFS |
| 2 | BFS |
| 3 | Dijkstra |
| 4 | A* with a null heuristic |
| 5 | A* with the misplaced blocks heuristic |
| 6 | A* with the move count heuristic |

### Constraint satisfaction

Solve a Blocks World constraint satisfaction problem using different solvers and constraint sets.

```bash
make cp
make cp CP_ARGS="4 3 2 3"
```

Parameters: number of blocks, number of stacks, constraint set, solver.

| Value | Constraint set |
|---|---|
| 1 | No constraints |
| 2 | Basic constraints |
| 3 | Basic and increasing-order constraints |
| 4 | Basic and decreasing-order constraints |
| 5 | Basic and regularity constraints |
| 6 | All constraints as defined by the project |

| Value | Solver |
|---|---|
| 1 | Backtracking |
| 2 | MAC |
| 3 | Heuristic MAC with domain size |
| 4 | Heuristic MAC with constraint count |

### Data mining

The generic data mining demonstration uses a sample Boolean database to illustrate frequent itemset extraction and association rule mining.

```bash
java -cp build datamining.Demo
```

Run `make` beforehand to compile the project.

## Demonstrations Requiring External Libraries

The original project also includes graphical demonstrations and data mining applied directly to randomly generated Blocks World configurations.

These demonstrations require additional Java libraries originally provided as part of the course:

| Library | Purpose |
|---|---|
| `blocksworld.jar` | Graphical representation and animation |
| `bwgenerator.jar` | Random Blocks World configuration generation |

These libraries are not distributed with this repository. If available, they should be placed in the `lib/` directory at the repository root, alongside `src/` and the Makefile.

### Graphical representation

Display a randomly generated Blocks World configuration.

```bash
make representation
make representation REPRESENTATION_ARGS="7 4"
```

Parameters: number of blocks, number of stacks.

<p align="center">
  <img src="assets/representation.png" alt="Blocks World configuration" width="500">
</p>

### Graphical simulation

Visualize the execution of a plan step by step.

```bash
make simulation
make simulation SIMULATION_ARGS="3 3 2 4 1"
```

Parameters: number of blocks, number of stacks, planner, constraint set and delay between steps in seconds.

<p align="center">
  <img src="assets/hanoi.gif" alt="Towers of Hanoi planning simulation" width="500">
</p>

### Blocks World data mining

Generate random configurations, convert them into Boolean transactions and extract frequent itemsets and association rules.

```bash
make datamining
```

## Tests

The original validation suites cover modelling, planning, constraint satisfaction and data mining.

They require the following standalone test libraries, provided during the course and not distributed with this repository:

- `modellingtests.jar`
- `planningtests.jar`
- `cptests.jar`
- `dataminingtests.jar`

If these libraries are available in `lib/`, the tests can be executed with:

```bash
make test
```

## Project Structure

```text
src/
├── modelling/           # Variables and constraints
├── planning/            # Search and planning algorithms
├── cp/                  # Constraint satisfaction solvers
├── datamining/          # Frequent itemsets and association rules
└── blocksworld/
    ├── model/           # Blocks World domain model
    ├── heuristics/      # Domain-specific planning heuristics
    └── demos/
        ├── cli/         # Command-line demonstrations
        ├── gui/         # Graphical demonstrations
        └── util/        # Shared utilities
```

## Documentation

The [original project report](doc/rapport.pdf) provides detailed explanations of the architecture, algorithms, implementation choices and demonstrations.

## Authors

- [Tchonchoko KAGBERE](https://github.com/DancingDog73)
- [Yendoumban NANMEDIGOU](https://github.com/ynanme)

Developed at Université de Caen Normandie as part of the *Decision Support and Artificial Intelligence* (from the original *Aide à la décision et intelligence artificielle*) course (2024–2025).
