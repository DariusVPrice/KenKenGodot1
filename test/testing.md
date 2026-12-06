# KenKen Puzzle Generator & Solver — Testing Documentation

## 1. Testing Methodology

This project uses a test-first development approach for new system components. Development is performed individually using an incremental software development process.

The initial interactive grid was implemented before the automated testing framework was introduced. Regression tests are being developed for the existing functionality. Subsequent system components will follow a test-first approach.

Each development increment follows the Red–Green–Refactor cycle:

1. Define the expected component behavior.
2. Develop automated tests before implementing the functionality.
3. Execute the tests to identify missing or incorrect behavior.
4. Implement the functionality required to satisfy the tests.
5. Refactor the implementation where necessary.
6. Execute the complete test suite to identify regressions.
7. Document and save the test results.

## 2. Testing Environment

- Game Engine: Godot 4
- Programming Language: GDScript
- Testing Framework: Godot Unit Test (GUT)
- Operating System: Windows
- Version Control: Git/GitHub

## 3. Unit Testing

Unit tests evaluate the behavior of individual system components, including:

- Individual puzzle cells
- Cage definitions
- Puzzle validation
- Puzzle solving algorithms
- Puzzle generation algorithms

Tests evaluate both valid and invalid inputs, boundary conditions, expected outputs, and component behavior.

## 4. Integration Testing

Integration tests evaluate interactions between multiple application components.

Examples include cell selection, keyboard input, board creation, puzzle generation, puzzle validation, and puzzle solving.

The completed integration test suite will verify that these components operate together correctly within the application.

## 5. Test Data

Reusable test data is stored in the `test/data` directory. Additional test inputs are defined within individual test scripts.

Test data includes valid puzzle configurations, known solutions, incomplete puzzles, overlapping cages, disconnected cages, invalid arithmetic operators, and out-of-range cell values.

## 6. Invalid Inputs and Edge Cases

The testing strategy includes negative testing to verify that invalid puzzle configurations are rejected.

Examples include:

- A cell assigned to multiple cages
- Duplicate cells within a cage
- Cells outside the puzzle boundaries
- Cells not assigned to any cage
- Empty cages
- Disconnected cages
- Invalid arithmetic operators
- Invalid target values
- Duplicate values in rows or columns
- Puzzles with no valid solution
- Puzzles with multiple valid solutions

## 7. Test Execution and Results

The complete automated test suite is executed after each completed system increment.

Test execution results will be stored in the `test/results` directory. Where applicable, both initial failing tests and subsequent passing tests will be retained to demonstrate the test-first development process.

Actual test execution results will be added as development progresses.

## 8. Acceptance Criteria

A system increment is considered complete when its intended functionality has been implemented, all applicable automated tests pass, and no regressions have been identified in previously implemented components.
