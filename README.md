# CSE233 Assignment 2 - Basic Forks and C Style Development

This repo has the Lab 5 C examples for CSE233 (Operating Systems). It includes
the code, my written answers in Answers.txt, a Makefile that builds every
example, and screenshots of the project files.

## Contents

- process_creation.c - Exercise 1, the fork() example.
- file1.c and file2.c - Exercise 5, two files that the linker joins into one program.
- simple_program.c - Exercise 6, the program I use with ldd.
- Makefile - builds all the examples.
- Answers.txt - my answers for all the lab exercises, the linker and the loader.
- screenshots/ - pictures of the Makefile, the answers, the README and the LICENSE.
- LICENSE - MIT license.

## Build

I used Ubuntu (WSL) with GCC 15.2, because fork() and ldd need a POSIX system.

```bash
git clone https://github.com/Yousif-jox/OS-Assignment2.git
cd OS-Assignment2
make
```

This builds process_creation, output_program and simple_program.

## Usage

Run the programs:

```bash
./process_creation
./output_program
./simple_program
```

Or build and run all of them:

```bash
make run
```

To see the libraries simple_program uses:

```bash
ldd simple_program
```

To remove the build files:

```bash
make clean
```

## Screenshots

The Makefile:

![Makefile](screenshots/01-makefile.png)

The answers, part 1:

![Answers part 1](screenshots/02-answers-part1.png)

The answers, part 2 (linker and loader):

![Answers part 2](screenshots/03-answers-part2.png)

The README, part 1:

![README part 1](screenshots/04-readme-part1.png)

The README, part 2:

![README part 2](screenshots/05-readme-part2.png)

The LICENSE:

![LICENSE](screenshots/06-license.png)

## License

MIT. See the LICENSE file.