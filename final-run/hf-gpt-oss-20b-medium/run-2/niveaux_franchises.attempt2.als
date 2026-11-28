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

fact DeductibleConstraints {
    all dl: DeductibleLevel |
        // Each base coverage and every RiskType have exactly one DeductibleValue
        all cov: dl.product.base_coverages, rt: RiskType |
            one dl.coverages[dl.product][cov][rt]
        // All pairs appearing in coverages are from base or optional coverages
        // and the risk type is among the coverage's risk types
        all cov: Coverage, rt: RiskType |
            (cov in dl.product.base_coverages + dl.product.optional_coverages &&
             rt in cov.risk_types) implies
                (cov in dl.coverages[dl.product] &&
                 rt in dl.coverages[dl.product][cov])
        // No other pairs appear in coverages
        all cov: Coverage, rt: RiskType |
            (cov in dl.coverages[dl.product] &&
             rt in dl.coverages[dl.product][cov]) implies
                (cov in dl.product.base_coverages + dl.product.optional_coverages &&
                 rt in cov.risk_types)
}