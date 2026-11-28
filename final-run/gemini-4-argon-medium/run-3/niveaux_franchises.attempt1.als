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
    all dl: DeductibleLevel | {
        all c: dl.product.base_coverages, r: RiskType | one dl.coverages[c][r]
        dl.coverages.DeductibleValue = (dl.product.(base_coverages + optional_coverages) <: risk_types)
    }
}