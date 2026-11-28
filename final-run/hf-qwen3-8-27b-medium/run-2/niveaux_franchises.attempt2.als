sig DeductibleLevel {
    product: one Product,
    coverages: Coverage * RiskType * DeductibleValue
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
    all dl: DeductibleLevel, c: dl.product.base_coverages, rt: RiskType |
        # { dv: DeductibleValue | (c, rt, dv) in dl.coverages } = 1
}

fact {
    all dl: DeductibleLevel |
        { t: Coverage * RiskType | some dv: DeductibleValue | (t.first, t.second, dv) in dl.coverages } =
        { t: Coverage * RiskType | t.first in dl.product.base_coverages + dl.product.optional_coverages && t.second in t.first.risk_types }
}