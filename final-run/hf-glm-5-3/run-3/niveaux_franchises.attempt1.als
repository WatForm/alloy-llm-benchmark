sig DeductibleValue {}

sig RiskType {}

sig Coverage {
  risk_types : set RiskType
}

sig Product {
  base_coverages : set Coverage,
  optional_coverages : set Coverage,
  risk_types : set RiskType
}

sig DeductibleLevel {
  product : one Product,
  coverages : Coverage -> RiskType -> DeductibleValue
}

fact BaseCoverageDeductibleValues {
  all dl : DeductibleLevel, c : dl.product.base_coverages, r : RiskType |
    one dl.coverages[c][r]
}

fact CoverageRelationConstraint {
  all dl : DeductibleLevel, c : Coverage, r : RiskType |
    some dl.coverages[c][r] iff
      ((c in dl.product.base_coverages or c in dl.product.optional_coverages)
        and r in c.risk_types)
}