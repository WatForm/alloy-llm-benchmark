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

fact oneDeductibleValueForBaseCoverages {
  all d: DeductibleLevel, c: Coverage, r: RiskType |
    (c in d.product.base_coverages) =>
      (one v: DeductibleValue | c->r->v in d.coverages)
}

fact coveragesDomain {
  all d: DeductibleLevel, c: Coverage, r: RiskType |
    (some v: DeductibleValue | c->r->v in d.coverages) <=>
      (((c in d.product.base_coverages) || (c in d.product.optional_coverages)) && (r in c.risk_types))
}