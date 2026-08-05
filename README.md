# CMSC 124 Lab 0 reference template: Julia

A finished Lab 0 project in Julia, kept as a reference. It's here for two reasons: to give you a known-good file layout when your own setup is stuck, and to give me a small project to check the commands printed in the Lab 0 manual against.

The program is deliberately boring. `run` takes one UTF-8 source-file path and copies that file to standard output. A missing or unreadable path prints a diagnostic on standard error and exits 65. That's enough to exercise argument passing, file reading, stdout, exit codes, the build artifact, the test manifest, and the toolchain, without pretending to be an interpreter.

## Try it

```bash
./build.sh
./run tests/lab0/hello.src
curl -sSL https://raw.githubusercontent.com/WhiteLicorice/cmsc-124-harness/v1.1/run_tests.py -o run_tests.py
python run_tests.py tests/lab0
```

Run those from Git Bash on Windows, not PowerShell. Both scripts are bash.

## What this is not

This isn't a head start on your interpreter, and copying it wholesale won't earn you anything. It's plumbing. Read it when your own `build.sh` or `run` is misbehaving and you want to see a working one.

## Validation record

**Windows, 30 July 2026.** Windows 11 Home, build 26200. Shell: Git Bash. Cloned into a path containing spaces with Git's normal Windows line-ending handling (`core.autocrlf=true`), then run through the full sequence: `./build.sh` twice, `./run tests/lab0/hello.src` compared byte-for-byte against `tests/lab0/hello.expected`, the pinned harness (`python run_tests.py tests/lab0`), generated output deleted and rebuilt from clean, and three failure cases (no argument, missing file, unreadable file) each checked for exit code 65, empty stdout, and a non-empty stderr diagnostic.

Toolchain observed:

```
julia version 1.12.6 (Windows host)
julia version 1.10.11 (GitHub Actions, resolved by version: 'min')
```

**Ubuntu, 5 August 2026.** The committed `.github/workflows/test.yml` runs green on `ubuntu-latest` against `cmsc-124-harness/v1.1`, reporting `1/1 tests passed`. It last ran green against `v1.0` on 30 July 2026, before the harness pin moved. `version: 'min'` resolves the earliest release allowed by `[compat]`, which is the 1.10 line.

**Installation routes.** The Windows, Linux, and macOS install commands in the manual's Julia section were audited against official documentation and live package-manager metadata on 30 July 2026 (the Microsoft Store identifier `9NJNWW8PVKMN` resolves to Julia, published by JuliaHub, Inc., and `https://install.julialang.org` answers). They were **not** exercised on a freshly imaged machine, so treat them as verified-on-paper rather than verified-end-to-end.

**Known limitation.** Because `Project.toml` carries a `name` and `uuid`, Julia treats this directory as a package, and `Pkg.instantiate()` insists on a matching module file. That's why `src/Cmsc124Lab0Julia.jl` sits alongside `src/main.jl`. If you rename the project, rename that file to match. The Windows run used an official portable Julia archive rather than the Microsoft Store package, so the installer itself wasn't exercised.

## Relationship to the manual

There's no build artifact here: `build.sh` only resolves dependencies and `run` hands `src/main.jl` to Julia each time. That's expected, and section 8 says so.

## License

MIT. See [LICENSE](LICENSE).
