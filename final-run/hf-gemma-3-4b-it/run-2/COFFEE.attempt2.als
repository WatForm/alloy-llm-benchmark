```alloy
sig Thing {}
sig Property {}
sig QualitativeState {
    INCREASING
    DECREASING
    NOCHANGE
}
sig Process {}
sig Heat {}
sig Substance {}
sig Cup extends Thing {}
sig ThermalThing extends Thing {}
sig PropertyType extends Property {}
sig ThermalProperty extends PropertyType {}
sig TemperatureProperty extends ThermalProperty {}
sig HeatProperty extends HeatProperty {}
sig QualitativeStateType extends QualitativeState {}
sig HeatFlow extends Process {}
sig greaterThan extends Heat {}
sig touches extends Thing {}
sig Temperature_OF_COFFEE extends TemperatureProperty {}
sig Temperature_OF_CUP extends TemperatureProperty {}
sig Heat_OF_COFFEE extends HeatProperty {}
sig Heat_OF_CUP extends HeatProperty {}

dif {
    INCREASING : QualitativeState
    DECREASING : QualitativeState
    NOCHANGE : QualitativeState
}

dif {
    HEAT : Heat
    TEMPERATURE : TemperatureProperty
}

dif {
    HeatFlow : Process
}

dif {
    Cup : Thing
    ThermalThing : Thing
}

ref disjoint (Thing, Property, QualitativeState, Process)
inv EveryThing { touches <-> one Thing }
inv EveryProperty { influences some Property }
inv QualState { element only {INCREASING, DECREASING, NOCHANGE} }
inv EveryThing { type = "ThermalThing" }
inv ExactlyOneSubstance { Coffee := Substance }
inv ExactlyOneCup { Cup := Cup }
inv EveryProperty { type = "ThermalProperty" }
inv HeatAndTemperature { HEAT intersects TEMPERATURE = false }
inv TemperatureNames { Temperature_OF_COFFEE exists in TEMPERATURE, Temperature_OF_CUP exists in TEMPERATURE }
inv HeatNames { Heat_OF_COFFEE exists in HEAT, Heat_OF_CUP exists in HEAT }
inv EveryProcess { increases = one Heat, decreases = one Heat }
inv HeatGreaterThan { greaterThan is empty }
inv TouchesSymmetric { touches is symmetric }
inv CoffeeProperty { Coffee hasProperty Temperature_OF_COFFEE and Heat_OF_COFFEE }
inv CupProperty { Cup hasProperty Temperature_OF_CUP and Heat_OF_CUP }
inv IfNotTouches { implies (not (touches Cup or touches Coffee)) implies (greaterThan is empty) and (HeatFlow is absent) }
inv TouchesCondition { implies (touches Cup or touches Coffee) implies (greaterThan = from HEAT_OF_COFFEE to HEAT_OF_CUP or greaterThan = from HEAT_OF_CUP to HEAT_OF_COFFEE or greaterThan differs from (from HEAT_OF_COFFEE to HEAT_OF_CUP and from HEAT_OF_CUP to HEAT_OF_COFFEE)) }
inv IfTouchesAndDiffers { implies (touches Cup or touches Coffee) and (greaterThan differs from (from HEAT_OF_COFFEE to HEAT_OF_CUP and from HEAT_OF_CUP to HEAT_OF_COFFEE)) implies (increases differs from (HeatFlow to HEAT_OF_COFFEE and HeatFlow to HEAT_OF_CUP) and decreases differs from (HeatFlow to HEAT_OF_COFFEE and HeatFlow to HEAT_OF_CUP)) }
inv IfTouchesAndSame { implies (touches Cup or touches Coffee) and (greaterThan = from HEAT_OF_CUP to HEAT_OF_COFFEE) implies (state = {HEAT_OF_COFFEE : INCREASING, TEMPERATURE_OF_COFFEE : INCREASING, HEAT_OF_CUP : DECREASING, TEMPERATURE_OF_CUP : DECREASING} and increases = HeatFlow to HEAT_OF_COFFEE and decreases = HeatFlow to HEAT_OF_CUP) }
inv IfTouchesAndReverse { implies (touches Cup or touches Coffee) and (greaterThan = from HEAT_OF_COFFEE to HEAT_OF_CUP) implies (state = {HEAT_OF_COFFEE : DECREASING, TEMPERATURE_OF_COFFEE : DECREASING, HEAT_OF_CUP : INCREASING, TEMPERATURE_OF_CUP : INCREASING} and decreases = HeatFlow to HEAT_OF_COFFEE and increases = HeatFlow to HEAT_OF_CUP) }
```