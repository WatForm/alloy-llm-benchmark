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

fact ExactlyOneDeductibleValuePerBaseCoverageAndRiskType {
  all d: DeductibleLevel, b: d.product.base_coverages, r: RiskType |
    one r.(b.(d.coverages))
}

fact CoveragePairsDefinition {
  all d: DeductibleLevel |
    d.coverages.DeductibleValue =
      {c: Coverage, r: RiskType |
        c in (d.product.base_coverages + d.product.optional_coverages) and
        r in c.risk_types}
}