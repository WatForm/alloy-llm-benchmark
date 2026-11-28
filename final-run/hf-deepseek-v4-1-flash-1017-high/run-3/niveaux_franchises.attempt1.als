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
  all d: DeductibleLevel, c: Coverage, r: RiskType |
    (some dv: DeductibleValue | (c -> r -> dv) in d.coverages) iff
    ((c in d.product.base_coverages or c in d.product.optional_coverages)
      and (r in c.risk_types))
}

fact {
  all d: DeductibleLevel, c: Coverage, r: RiskType |
    (c in d.product.base_coverages) implies
      (one dv: DeductibleValue | (c -> r -> dv) in d.coverages)
}