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
    all dl: DeductibleLevel, c: Coverage, r: RiskType |
        c in dl.product.base_coverages && r in c.risk_types implies
        one dl.coverages[c][r]

    all dl: DeductibleLevel, c: Coverage, r: RiskType |
        some dl.coverages[c][r] iff
        c in dl.product.base_coverages + dl.product.optional_coverages && r in c.risk_types
}