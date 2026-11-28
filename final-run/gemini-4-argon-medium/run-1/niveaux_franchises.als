sig DeductibleLevel {
    product: one Product,
    coverages: Coverage -> RiskType -> DeductibleValue
}

sig Product {
    base_coverages: set Coverage,
    optional_coverages: set Coverage,
    risk_types: set RiskType
}

sig Coverage {
    risk_types: set RiskType
}

sig RiskType {}

sig DeductibleValue {}

fact {
    all d: DeductibleLevel, c: d.product.base_coverages, r: RiskType |
        one d.coverages[c][r]
    
    all d: DeductibleLevel |
        d.coverages.DeductibleValue = { c: d.product.(base_coverages + optional_coverages), r: c.risk_types }
}