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
        all cov: dl.product.base_coverages, rt: RiskType |
            one dl.coverages[cov][rt]
        all cov: dl.product.base_coverages + dl.product.optional_coverages, rt: RiskType |
            rt in cov.risk_types implies one dl.coverages[cov][rt]
        all cov: Coverage, rt: RiskType |
            (rt in dl.coverages[cov]) iff
                (cov in dl.product.base_coverages + dl.product.optional_coverages and rt in cov.risk_types)
}