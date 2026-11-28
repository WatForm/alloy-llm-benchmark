sig DeductibleLevel {
    product: one Product,
    coverages: Coverage -> RiskType -> DeductibleValue
}

sig Product {
    base_coverages: Coverage,
    optional_coverages: Coverage,
    risk_types: RiskType
}

sig Coverage {
    risk_types: RiskType
}

sig RiskType {}

sig DeductibleValue {}

fact {
    all dl: DeductibleLevel, c: Coverage, rt: RiskType |
        c in dl.product.base_coverages && rt in c.risk_types => #dl.coverages[c][rt] = 1
}

fact {
    all dl: DeductibleLevel, c: Coverage, rt: RiskType |
        dl.coverages[c][rt] != none <=>
            c in dl.product.base_coverages + dl.product.optional_coverages &&
            rt in c.risk_types
}