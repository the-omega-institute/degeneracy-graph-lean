// Source binding for the registered Lake build and axiom audit.
// Lean checks the statements and proofs in the subsequent registered operation.
#![allow(unexpected_cfgs)]
#[cfg(not(verus_keep_ghost))]
use vstd::prelude::verus;
#[cfg(verus_keep_ghost)]
use vstd::prelude::*;

verus! {
pub fn check_inputs() -> (sources: [&'static str; 9])
    ensures sources@.len() == 9,
{
    [
        include_str!("../../.chrono-harness/ci/prepare-lean.sh"),
        include_str!("../../CheckAxioms.lean"),
        include_str!("../../DegeneracyGraph.lean"),
        include_str!("../../DegeneracyGraph/DegeneracyGraphDeterminant.lean"),
        include_str!("../../DegeneracyGraph/DegeneracyGraphDeterminantFactorization.lean"),
        include_str!("../../DegeneracyGraph/DegeneracyGraphDeterminantMultiplicity.lean"),
        include_str!("../../DegeneracyGraph/DegeneracyGraphDeterminantRecurrence.lean"),
        include_str!("../../DegeneracyGraph/DegeneracyGraphMonomialBasis.lean"),
        include_str!("../../lakefile.toml"),
    ]
}
}
