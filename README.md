# KenKen Puzzle Generator & Solver

A KenKen puzzle application developed using **Godot 4 and GDScript**.



## Project Overview

KenKen is a mathematical logic puzzle in which players fill an N×N grid using numbers from 1 to N, following three main rules:

- Each row must contain every number from 1 to N exactly once.
- Each column must contain every number from 1 to N exactly once.
- Groups of cells, called *cages*, must satisfy their assigned arithmetic operations and target values.

This application will combine puzzle generation, constraint validation, and algorithmic solving within an interactive Godot interface.

## Development Status

**Current Phase: Initial Grid Implementation**

The project is in early development, beginning with a functional 4×4 puzzle board.

## Technologies

- **Engine:** Godot 4
- **Language:** GDScript
- **Version Control:** Git / GitHub

## Development History

This repository represents the second iteration of the KenKen project.

The original implementation was started in Python using Pygame. During early development, I decided to restart the project using Godot and GDScript to take advantage of Godot's scene system, reusable UI components, and cross-platform capabilities.

The original Pygame implementation has been discontinued, and active development continues in this repository.

## Running the Project

1. Install [Godot 4](https://godotengine.org/).
2. Clone this repository.
3. Open Godot and import the `project.godot` file.
4. Run the main scene.
