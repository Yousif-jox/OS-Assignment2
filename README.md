# CSE233 - Assignment 2

## Basic Forks and C Style Development

This repository has the Lab 5 C examples and the process-management exercises for the CSE233 Operating Systems course.

## Project contents

- `process_creation.c` - creates a child process with `fork()`.
- `file1.c` and `file2.c` - two source files that are linked into one program.
- `simple_program.c` - small program used with `ldd`.
- `Makefile` - builds the three executable programs.
- `Answers.txt` - written answers and the lab commands.
- `LICENSE` - MIT License.

## Requirements

- Linux or a compatible Unix-like environment
- GCC
- GNU Make
- `ldd` (usually available on Linux systems)

On Ubuntu or Debian, install the compiler and build tools with:

```bash
sudo apt update
sudo apt install gcc make
```

## Build

Open a terminal in the project directory and run:

```bash
make
```

## Run the programs

```bash
./process_creation
./output_program
./simple_program
```

The parent and child output from `process_creation` may appear in either order because process scheduling is controlled by the operating system.

## Inspect dynamic libraries

```bash
ldd simple_program
```

The output lists the shared libraries required by the executable. The exact results can differ between systems.

## Process-management exercises

Start a background process:

```bash
sleep 300 &
jobs
```

Find its process ID:

```bash
ps aux | grep sleep
```

Stop it:

```bash
kill PID
```

Pause and resume a process:

```bash
kill -STOP PID
kill -CONT PID
```

Replace `PID` with the actual process ID.

## Clean generated executables

```bash
make clean
```

## Example workflow

The programs are small, so a full build, run and clean cycle takes only a few seconds.

## Visuals

The Makefile:

![The Makefile](screenshots/01-makefile.png)

The written answers, part 1:

![Answers, part 1](screenshots/02-answers-part1.png)

The answers, part 2 (linker and loader):

![Answers, part 2](screenshots/03-answers-part2.png)

The README, part 1:

![README, part 1](screenshots/04-readme-part1.png)

The README, part 2:

![README, part 2](screenshots/05-readme-part2.png)

The LICENSE:

![LICENSE](screenshots/06-license.png)

Compiling and running the programs:

![Compiling and running the programs](screenshots/07-run-programs.png)

The process-management commands:

![Process-management commands](screenshots/08-process-exercises.png)

## Authors

Yousif.

## License

This project is distributed under the MIT License. See the `LICENSE` file.