#!/usr/bin/env bash
# build.sh
set -e
julia --project -e 'using Pkg; Pkg.instantiate()'
