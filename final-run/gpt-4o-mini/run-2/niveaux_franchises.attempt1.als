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
            all r: RiskType, c: Coverage | 
                (c in p.base_coverages or c in p.optional_coverages) implies 
                (r in c.risk_types) 
                implies (dl.coverages[c, r] in DeductibleValue)
    
    all dl: DeductibleLevel | 
        let p = dl.product |
            all c: Coverage, r: RiskType |
                (dl.coverages[c, r] in DeductibleValue) implies 
                (c in p.base_coverages or c in p.optional_coverages) and 
                (r in c.risk_types)
}