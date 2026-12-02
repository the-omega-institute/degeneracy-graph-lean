#!/bin/sh
set -eu

# Use the Lean pin consumed by the documented local Lake build.
pin=$(cat lean-toolchain)
case "$pin" in
    leanprover/lean4:v*) version=${pin#leanprover/lean4:v} ;;
    *) printf "Unsupported Lean pin: %s\n" "$pin" >&2; exit 1 ;;
esac
mise install "lean@$version"
mise exec "lean@$version" -- lake exe cache get \
    Mathlib.Algebra.Polynomial.BigOperators \
    Mathlib.Data.Complex.Basic \
    Mathlib.Data.Fintype.Pi \
    Mathlib.Data.Fintype.Sort \
    Mathlib.LinearAlgebra.Matrix.Block \
    Mathlib.LinearAlgebra.Matrix.NonsingularInverse \
    Mathlib.LinearAlgebra.Matrix.ToLinearEquiv \
    Mathlib.LinearAlgebra.Vandermonde \
    Mathlib.RingTheory.Idempotents
printf "%s/bin\n" "$(mise where "lean@$version")" >> "${GITHUB_PATH:?}"
