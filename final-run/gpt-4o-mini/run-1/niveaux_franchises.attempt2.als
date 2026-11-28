sig DeductibleLevel {
    product: Product,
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
    all dl: DeductibleLevel | 
        let p = dl.product |
            all r: RiskType | 
                all c: Coverage | 
                    (c in p.base_coverages or c in p.optional_coverages) implies 
                        (r in c.risk_types <=> (c, r) in dl.coverages)
}

fact {
    all dl: DeductibleLevel |
        all c: Coverage, r: RiskType |
            (c in dl.product.base_coverages) implies 
                one dv: DeductibleValue | 
                    (c, r) in dl.coverages
}