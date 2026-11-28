sig DeductibleValue {}

sig RiskType {}

sig Coverage {
  risk_types: set RiskType
}

sig Product {
  base_coverages: set Coverage,
  optional_coverages: set Coverage,
  risk_types: set RiskType
}

sig DeductibleLevel {
  product: one Product,
  coverages: Coverage -> RiskType -> DeductibleValue
}

fact {
  all level: DeductibleLevel |
    all coverage: level.product.base_coverages |
      all risk: RiskType |
        one value: DeductibleValue |
          coverage -> risk -> value in level.coverages
}

fact {
  all level: DeductibleLevel, coverage: Coverage, risk: RiskType |
    (some value: DeductibleValue |
      coverage -> risk -> value in level.coverages)
    iff
    (coverage in
      (level.product.base_coverages + level.product.optional_coverages)
      and risk in coverage.risk_types)
}