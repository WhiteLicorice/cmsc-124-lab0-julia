# About this template

This is the Julia reference project for CMSC 124 Lab 0. It gives you a known-good file layout when your own setup is stuck, and it gives the instructor a small project for checking the commands printed in the Lab 0 manual.

The program is deliberately simple: `run` accepts one UTF-8 source-file path and copies that file to standard output. A missing or unreadable path produces a diagnostic on standard error and exit code 65.

## Validation record

- Windows version: clean Windows 11 validation pending
- Shell: Git Bash
- Installation route: Juliaup through the Microsoft Store package exposed by WinGet
- Toolchain versions: pending clean-machine validation
- Build: `./build.sh`
- Direct run: `./run tests/lab0/hello.src`
- Harness: `python run_tests.py tests/lab0`
- Ubuntu Actions: pending publication
- Test date: pending
- Known limitations: Julia resolves dependencies during `build.sh` but compiles `src/main.jl` while `run` executes it
- Manual relationship: its compatibility range, launchers, tests, and workflow follow the Julia section
