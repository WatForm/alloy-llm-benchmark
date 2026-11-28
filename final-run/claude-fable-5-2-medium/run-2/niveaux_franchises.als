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

fact BaseCoveragesHaveExactlyOneValue {
  all d: DeductibleLevel, c: d.product.base_coverages, r: RiskType |
    one d.coverages[c][r]
}

fact CoveragePairsMatchProduct {
  all d: DeductibleLevel |
    (d.coverages).DeductibleValue = { c: Coverage, r: RiskType |
      c in d.product.(base_coverages + optional_coverages) and
      r in c.(Coverage <: risk_types) }
}