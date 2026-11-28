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

inv : forall d : DeductibleLevel;
    d.product != null
    and
    d.coverages != null

inv : forall d : DeductibleLevel;
    d.product.base_coverages != null
    and
    d.product.optional_coverages != null
    and
    d.product.risk_types != null

inv : forall d : DeductibleLevel;
    d.coverages = { (c, r) | c in d.product.base_coverages, r in d.product.risk_types } .union { (c, r) | c in d.product.optional_coverages, r in d.product.risk_types }

inv : forall c : Coverage;
    c.risk_types != null
```