```alloy
sig Thing extends Mineral {}
sig Property extends Mineral {}
sig QuallitativeState extends Mineral {}
sig Process extends Mineral {}
sig Substance extends Mineral {}
sig Cup extends Mineral {}
sig Coffee extends Mineral {}
sig Heat extends Mineral {}
sig Temperature extends Mineral {}
sig HeatFlow extends Process {}

pred disjoint {
    Thing # Thing = {} /\
    Property # Property = {} /\
    QuallitativeState # QuallitativeState = {} /\
    Process # Process = {}
}

fact Thing_Disjoint {
    Thing # Thing = {}
}

fact Property_Disjoint {
    Property # Property = {}
}

fact QuallitativeState_Disjoint {
    QuallitativeState # QuallitativeState = {INCREASING, DECREASING, NOCHANGE}
}

fact ThermalThing {
    Thing extends Mineral /\
    Thing isa ThermalThing
}

fact OneSubstance_OneCup {
    Substance = Coffee /\
    Cup = Cup
}

fact DistinctThermalThing {
    Substance # Cup = {} /\
    Substance # Cup = {}
}

fact ThermalProperty {
    Property extends Mineral /\
    Property isa ThermalProperty
}

fact Heat_Temperature_Disjoint {
    Heat # Temperature = {}
}

fact Temperature_Elements {
    Temperature = {TEMPERATURE_OF_COFFEE, TEMPERATURE_OF_CUP}
}

fact Heat_Elements {
    Heat = {HEAT_OF_COFFEE, HEAT_OF_CUP}
}

fact HeatFlow_Process {
    Process = {HeatFlow}
}

fact Increases_Decreases {
    HeatFlow isa Process /\
    HeatFlow ins Heat /\
    HeatFlow ins Heat
}

fact touches {
    Thing # Thing = {} /\
    Thing isa Thing
}

fact hasProperty {
    Property # Thing = {} /\
    Thing isa Thing /\
    Thing extends Mineral /\
    Property isa ThermalProperty /\
    Property ins Thing
}

fact influences {
    Property # Property = {} /\
    Property isa ThermalProperty /\
    Property ins Property
}

fact state {
    QuallitativeState # QuallitativeState = {} /\
    QuallitativeState isa QuallitativeState
}

fact Coffee_Property {
    Coffee ins Thing /\
    Coffee extends Mineral /\
    Coffee ins {TEMPERATURE_OF_COFFEE, HEAT_OF_COFFEE}
}

fact Cup_Property {
    Cup ins Thing /\
    Cup extends Mineral /\
    Cup ins {TEMPERATURE_OF_CUP, HEAT_OF_CUP}
}

fact greaterThan {
    Heat # Heat = {} /\
    Heat isa Heat
}

fact HeatFlow_Heat {
    HeatFlow ins Heat
}

fact HeatFlow_greaterThan {
    HeatFlow isa Process /\
    HeatFlow ins Heat /\
    HeatFlow ins Heat
}

fact no_thermal_touch {
    Thing ins Thing /\
    Thing # Cup = {} /\
    Thing # Coffee = {} /\
    HeatFlow = {}
}

fact greaterThan_relation {
    Heat # Heat = {} /\
    Heat isa Heat /\
    Heat ins Heat /\
    greaterThan ins Heat # Heat
}

fact touches_constraint {
    Thing ins Thing /\
    Thing isa Thing /\
    (Thing # Cup = {} || Thing # Coffee = {}) \/
    (greaterThan ins Heat # Heat /\
     (greaterThan = (Heat_OF_COFFEE extends Heat_OF_CUP) ||
      greaterThan = (Heat_OF_CUP extends Heat_OF_COFFEE) ||
      greaterThan != (Heat_OF_COFFEE extends Heat_OF_CUP) &&
      greaterThan != (Heat_OF_CUP extends Heat_OF_COFFEE))
}

fact increases_decreases_constraint {
    Thing ins Thing /\
    Thing isa Thing /\
    (Thing # Cup = {} || Thing # Coffee = {}) \/
    (greaterThan ins Heat # Heat /\
     (greaterThan = (Heat_OF_COFFEE extends Heat_OF_CUP) ||
      greaterThan = (Heat_OF_CUP extends Heat_OF_COFFEE)))
}

fact increases_decreases_constraint2 {
    Thing ins Thing /\
    Thing isa Thing /\
    (Thing # Cup = {} || Thing # Coffee = {}) \/
    (greaterThan ins Heat # Heat /\
     (greaterThan = (Heat_OF_COFFEE extends Heat_OF_CUP)))
}

fact increases_decreases_constraint3 {
    Thing ins Thing /\
    Thing isa Thing /\
    (Thing # Cup = {} || Thing # Coffee = {}) \/
    (greaterThan ins Heat # Heat /\
     (greaterThan = (Heat_OF_COFFEE extends Heat_OF_CUP)))
}

fact state_assignment {
    Thing ins Thing /\
    Thing isa Thing /\
    (Thing # Cup = {} || Thing # Coffee = {}) \/
    (greaterThan = (Heat_OF_COFFEE extends Heat_OF_CUP) ||
     greaterThan = (Heat_OF_CUP extends Heat_OF_COFFEE))
}
```