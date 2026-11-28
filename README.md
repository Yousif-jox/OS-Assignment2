# OS-Assignment 2

> CSE233 Operating Systems — Assignment 2: Basic forks and C-style development.

The Lab 5 code examples are reproduced, explained and built here: process
creation with `fork()`, starting/stopping/pausing/resuming processes from the
shell, and the roles of the linker and loader.

## Table of Contents

- [Project structure](#project-structure)
- [Requirements](#requirements)
- [Build](#build)
- [Usage](#usage)
- [Assignment answers](#assignment-answers)
- [Screenshots](#screenshots)
- [License](#license)

## Project structure

```
.
├── Makefile                        # builds and runs every example
├── answers.txt                     # written answers for the assignment
├── src/
│   ├── process_creation.c          # Exercise 1: fork() demo
│   ├── file1.c                     # Exercise 5: hello() definition
│   ├── file2.c                     # Exercise 5: main() that calls hello()
│   └── simple_program.c            # Exercise 6: minimal program for ldd
├── scripts/
│   └── lab5_shell_exercises.sh     # Exercises 2-4: &, jobs, ps, kill -STOP/-CONT
├── screenshots/                    # real output of compiling and running
└── LICENSE
```

## Requirements

- `gcc` (supports `fork()` — Linux, WSL, or MSYS2)
- `make`
- `bash` and `ldd`

On Debian/Ubuntu:

```sh
sudo apt install gcc make
```

## Build

```sh
make            # builds bin/process_creation, bin/linker_demo, bin/simple_program
make clean      # removes bin/
```

## Usage

```sh
make run-process   # Exercise 1: fork() parent/child demo
make run-linker    # Exercise 5: two files linked into one program
make run-simple    # Exercise 6: simple program
make run-ldd       # Exercise 6: list dynamic libraries with ldd
make run-shell     # Exercises 2-4: background / stop / pause / resume a process
make run           # everything above (except run-shell)
```

## Assignment answers

The written explanations of every example, and the jobs of the linker and the
loader, are in [answers.txt](answers.txt).

## Screenshots

`screenshots/` contains PNG captures of compiling and running every program.
Each screenshot shows the command that was run and the output it produced.

## License

[MIT](LICENSE) © 2026 acwadtec-glitch