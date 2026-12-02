#!/bin/sh
set -eu

# Use the Lean pin consumed by the documented local Lake build.
pin=$(cat lean-toolchain)
case "$pin" in
    leanprover/lean4:v*) version=${pin#leanprover/lean4:v} ;;
    *) printf "Unsupported Lean pin: %s\n" "$pin" >&2; exit 1 ;;
esac
# The workflow-pinned mise does not register the lean shorthand.
tool="github:leanprover/lean4@$version"
mise install "$tool"
mise exec "$tool" -- lake exe cache get \
    Mathlib.Algebra.Polynomial.BigOperators \
    Mathlib.Data.Complex.Basic \
    Mathlib.Data.Fintype.Pi \
    Mathlib.Data.Fintype.Sort \
    Mathlib.LinearAlgebra.Matrix.Block \
    Mathlib.LinearAlgebra.Matrix.NonsingularInverse \
    Mathlib.LinearAlgebra.Matrix.ToLinearEquiv \
    Mathlib.LinearAlgebra.Vandermonde \
    Mathlib.RingTheory.Idempotents
tool_dir=$(mise where "$tool")
printf "%s/bin\n" "$tool_dir" >> "${GITHUB_PATH:?}"
