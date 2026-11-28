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

inv for all d : DeductibleLevel {
    d.product != null
}

inv for all d : DeductibleLevel {
    d.coverages != null
}

inv for all d : DeductibleLevel {
    d.coverages.size > 0
}

inv for all d : DeductibleLevel {
    d.product.base_coverages != null
}

inv for all d : DeductibleLevel {
    d.product.optional_coverages != null
}

inv for all d : DeductibleLevel {
    d.product.risk_types != null
}

inv for all d : DeductibleLevel {
    d.coverages = { (c, r) | c in d.product.base_coverages, r in d.product.risk_types } .union { (c, r) | c in d.product.optional_coverages, r in d.product.risk_types }
}

inv for all c : Coverage {
    c.risk_types != null
}
```