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
            all c: Coverage, rt: RiskType | 
                (c in p.base_coverages or c in p.optional_coverages) implies 
                (rt in c.risk_types <=> dl.coverages[c, rt] in DeductibleValue)

    all dl: DeductibleLevel | 
        let p = dl.product | 
            all c: Coverage | 
                c in p.base_coverages implies 
                (all rt: RiskType | 
                    dl.coverages[c, rt] in DeductibleValue) and 
                all c: Coverage | 
                    c in p.optional_coverages implies 
                    (all rt: RiskType | 
                        dl.coverages[c, rt] in DeductibleValue)
}