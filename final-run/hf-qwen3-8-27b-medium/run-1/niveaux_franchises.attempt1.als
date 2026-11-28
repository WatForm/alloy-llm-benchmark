sig DeductibleLevel {
    product: one Product,
    coverages: (Coverage & RiskType) -> DeductibleValue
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
        c in dl.product.base_coverages implies
        one { dv: DeductibleValue | (c, r, dv) in dl.coverages }

    all dl: DeductibleLevel, c: Coverage, r: RiskType |
        some dv: DeductibleValue | (c, r, dv) in dl.coverages
        iff
        c in (dl.product.base_coverages + dl.product.optional_coverages) && r in c.risk_types
}