sig DeductibleLevel {
    product: -> Product,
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

fact DeductibleLevelConstraints {
    all dl: DeductibleLevel |
        /* Coverage pairs derived from product's base or optional coverage and coverage's risk types must have exactly one DeductibleValue */
        all cov: Coverage, rt: RiskType |
            ((cov in dl.product.base_coverages + dl.product.optional_coverages) && (rt in cov.risk_types)) implies
                cov.rt in dl.coverages && one cov.rt in dl.coverages
        /* No other coverage-risktype pairs may appear in the coverages relation */
        all cov: Coverage, rt: RiskType |
            cov.rt in dl.coverages implies
                cov in dl.product.base_coverages + dl.product.optional_coverages && rt in cov.risk_types
}