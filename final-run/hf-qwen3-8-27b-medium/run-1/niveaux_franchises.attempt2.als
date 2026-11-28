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
    all dl : DeductibleLevel, c : Coverage, r : RiskType |
        c in dl.product.base_coverages implies one dl.coverages[c, r]

    all dl : DeductibleLevel |
        { (c, r) : Coverage, RiskType | some dl.coverages[c, r] } =
        { (c, r) : Coverage, RiskType | c in dl.product.base_coverages + dl.product.optional_coverages && r in c.risk_types }
}