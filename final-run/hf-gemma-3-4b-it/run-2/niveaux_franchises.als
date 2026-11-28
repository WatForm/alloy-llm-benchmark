```alloy
signature DeductibleLevel = {
    product : Product,
    coverages : set (Coverage, RiskType) -> DeductibleValue
}

signature Product = {
    base_coverages : set Coverage,
    optional_coverages : set Coverage,
    risk_types : set RiskType
}

signature Coverage = {
    risk_types : set RiskType
}

signature RiskType = {}

signature DeductibleValue = {}

fact {
    DeductibleLevel.product != null
}

fact {
    forall (d : DeductibleLevel) : DeductibleLevel.product != null
}

fact {
    forall (p : Product) : p.base_coverages != null
}

fact {
    forall (p : Product) : p.optional_coverages != null
}

fact {
    forall (c : Coverage) : c.risk_types != null
}

fact {
    forall (r : RiskType) : r != null
}

fact {
    forall (d : DeductibleLevel) : DeductibleLevel.coverages != null
}

fact {
    forall (p : Product) : p.risk_types != null
}

fact {
    forall (c : Coverage) : c.risk_types != null
}

fact {
    forall (d : DeductibleLevel) :
        forall (c : Coverage) :
            (c in d.product.base_coverages or c in d.product.optional_coverages) implies (c.risk_types subsets d.coverages.domain)
}

fact {
    forall (d : DeductibleLevel) :
        forall (c : Coverage) :
            forall (r : RiskType) :
                (c, r) in d.coverages implies (r in c.risk_types)
}
```