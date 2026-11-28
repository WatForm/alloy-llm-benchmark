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
        all c: dl.product.base_coverages, rt: c.risk_types |
            one dv: DeductibleValue | c -> rt -> dv in dl.coverages

        all c: Coverage, rt: RiskType |
            (some dv: DeductibleValue | c -> rt -> dv in dl.coverages) iff
            ((c in dl.product.base_coverages or c in dl.product.optional_coverages) and
             rt in c.risk_types)
    }
}