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
    all dl: DeductibleLevel, p: Product | 
        dl.product = p implies 
        // DeductibleValue for every combination of base_coverages and RiskType
        all c: BaseCoverage | 
            c in p.base_coverages implies 
            all rt: RiskType | 
                {
                    DeductibleValue exists : 
                    dl.coverages[c, rt]
                }
        and
        all c: OptionalCoverage | 
            c in p.optional_coverages implies 
            all rt: RiskType |
                {
                    DeductibleValue exists :
                    dl.coverages[c, rt]
                }
                
    // Set of pairs in dl.coverages relation exactly from base_coverages or optional_coverages and corresponding RiskTypes
    all dl: DeductibleLevel | 
        all c: Coverage, rt: RiskType | 
            (c in dl.product.base_coverages or c in dl.product.optional_coverages) 
            implies (rt in c.risk_types <=> c in dl.coverages.c[rt])
}