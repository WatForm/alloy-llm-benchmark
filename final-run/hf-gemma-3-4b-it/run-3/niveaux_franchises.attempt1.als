```alloy
sig DeductibleLevel {
    product : Product
    coverages : set (Coverage, RiskType) -> DeductibleValue
}

sig Product {
    base_coverages : set Coverage
    optional_coverages : set Coverage
    risk_types : set RiskType
}

sig Coverage {
    risk_types : set RiskType
}

sig RiskType {}

sig DeductibleValue {}

pred distinct_deductible_levels {
    DeductibleLevel := Distinct (DedLevel)
    all d : DeductibleLevel | d.product != null
}

pred product_deductible_level {
    DeductibleLevel := DedLevel
    Product := Prod | DedLevel.product == Prod
}

pred coverages_deductible_level {
    DeductibleLevel := DedLevel
    Coverage := Cov
    RiskType := RT | DedLevel.coverages <|> (Cov, RT)
}

pred base_coverages_product {
    Product := Prod
    Coverage := Cov | Prod.base_coverages.contains(Cov)
}

pred optional_coverages_product {
    Product := Prod
    Coverage := Cov | Prod.optional_coverages.contains(Cov)
}

pred risk_types_product {
    Product := Prod
    RiskType := RT | Prod.risk_types.contains(RT)
}

pred risk_types_coverage {
    Coverage := Cov
    RiskType := RT | Cov.risk_types.contains(RT)
}

pred coverage_risk_type_relation {
    DeductibleLevel := DedLevel
    Coverage := Cov
    RiskType := RT |
        (DedLevel.coverages.member((Cov, RT)) &&
        (Cov in Prod.base_coverages.union(Prod.optional_coverages) && RT in Cov.risk_types))
}

pred deductible_value_pairs {
    DeductibleLevel := DedLevel
    Product := Prod
    Coverage := Cov
    RiskType := RT |
        DedLevel.coverages.member((Cov, RT)) implies
        DedLevel.coverages.contains((Cov, RT)) &&
        DedLevel.coverages.member((Cov, RT))
}
```