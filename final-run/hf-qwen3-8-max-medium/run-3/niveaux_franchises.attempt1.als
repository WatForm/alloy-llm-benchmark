sig DeductibleLevel {
    product: one Product,
    coverages: Coverage -> RiskType -> lone DeductibleValue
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
    all dl: DeductibleLevel {
        all c: dl.product.base_coverages, r: RiskType |
            one dv: DeductibleValue | c -> r -> dv in dl.coverages
        all c: Coverage, r: RiskType |
            (some dv: DeductibleValue | c -> r -> dv in dl.coverages) iff
            (c in dl.product.base_coverages + dl.product.optional_coverages and r in c.risk_types)
    }
}