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
  all dl: DeductibleLevel | {
    let p = dl.product |
      all c: p.base_coverages, r: RiskType |
        r in c.risk_types => one dl.coverages[c][r] else no dl.coverages[c][r]
  }
}

fact {
  all dl: DeductibleLevel | {
    let p = dl.product |
      let all_pairs = {c: Coverage, r: RiskType | (c in p.base_coverages or c in p.optional_coverages) and r in c.risk_types} |
        all c: Coverage, r: RiskType | (c -> r in dl.coverages.DeductibleValue) <=> (c -> r in all_pairs)
  }
}