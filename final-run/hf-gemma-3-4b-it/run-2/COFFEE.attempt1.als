```alloy
sig Thing extends {
  touches : Thing
  hasProperty : Property
}

sig Property extends {
  influences : Property
  state : QualitativeState
}

sig QualitativeState {
  INCREASING
  DECREASING
  NOCHANGE
}

sig Process {
  increases : Heat
  decreases : Heat
}

sig Heat {
  greaterThan : Heat
}

sig Substance {
  Coffee : Heat
}

sig Cup extends ThermalThing {
  touches : Thing
  hasProperty : Property
}

sig ThermalThing extends Thing {
  type : "ThermalThing"
}

sig PropertyType extends Property {
  type : "ThermalProperty"
}

sig ThermalProperty extends PropertyType {
  HEAT
  TEMPERATURE
}

sig HeatProperty extends ThermalProperty {
  HEAT
  TEMPERATURE
}

sig TemperatureProperty extends HeatProperty {
  TEMPERATURE_OF_COFFEE
  TEMPERATURE_OF_CUP
}

sig HeatProperty extends HeatProperty {
  HEAT_OF_COFFEE
  HEAT_OF_CUP
}

sig ProcessType extends Process {
  type : "HeatFlow"
}

sig HeatFlow extends ProcessType {
  increases : Heat
  decreases : Heat
}

sig QualitativeStateType extends QualitativeState {
  type : "QualitativeState"
}

sig StateRelation extends Property {
  state : QualitativeStateType
}

def on Demand extends QualState {
  state := StateRelation.state
}

inv Disjoint {Thing, Property, QualState, Process}

inv EveryThing {
  touches <-> one Thing
  hasProperty some Property
}

inv EveryProperty {
  influences some Property
  state = one QualitativeState
}

inv QualState {
  element only {INCREASING, DECREASING, NOCHANGE}
}

inv EveryThing {
  type = "ThermalThing"
}

inv ExactlyOneSubstance {
  Coffee := Substance
}

inv ExactlyOneCup {
  Cup := Cup
}

inv EveryProperty {
  type = "ThermalProperty"
}

inv HeatAndTemperature {
  HEAT intersects TEMPERATURE = false
}

inv TemperatureNames {
  TEMPERATURE_OF_COFFEE exists in TEMPERATURE
  TEMPERATURE_OF_CUP exists in TEMPERATURE
}

inv HeatNames {
  HEAT_OF_COFFEE exists in HEAT
  HEAT_OF_CUP exists in HEAT
}

inv EveryProcess {
  increases = one Heat
  decreases = one Heat
}

inv HeatGreaterThan {
  greaterThan is empty
}

inv TouchesSymmetric {
  touches is symmetric
}

inv CoffeeProperty {
  Coffee hasProperty TEMPERATURE_OF_COFFEE and HEAT_OF_COFFEE
}

inv CupProperty {
  Cup hasProperty TEMPERATURE_OF_CUP and HEAT_OF_CUP
}

inv IfNotTouches {
  implies (not (touches Cup or touches Coffee)) implies (greaterThan is empty) and (HeatFlow is absent)
}

inv TouchesCondition {
  implies (touches Cup or touches Coffee) implies (
    (greaterThan = from HEAT_OF_COFFEE to HEAT_OF_CUP) or (greaterThan = from HEAT_OF_CUP to HEAT_OF_COFFEE) or (greaterThan differs from (from HEAT_OF_COFFEE to HEAT_OF_CUP and from HEAT_OF_CUP to HEAT_OF_COFFEE))
  )
}

inv IfTouchesAndDiffers {
  implies (touches Cup or touches Coffee) and (greaterThan differs from (from HEAT_OF_COFFEE to HEAT_OF_CUP and from HEAT_OF_CUP to HEAT_OF_COFFEE)) implies (
    increases differs from (HeatFlow to HEAT_OF_COFFEE and HeatFlow to HEAT_OF_CUP) and
    decreases differs from (HeatFlow to HEAT_OF_COFFEE and HeatFlow to HEAT_OF_CUP)
  )
}

inv IfTouchesAndSame {
  implies (touches Cup or touches Coffee) and (greaterThan = from HEAT_OF_CUP to HEAT_OF_COFFEE) implies (
    state = {HEAT_OF_COFFEE : INCREASING, TEMPERATURE_OF_COFFEE : INCREASING, HEAT_OF_CUP : DECREASING, TEMPERATURE_OF_CUP : DECREASING} and
    increases = HeatFlow to HEAT_OF_COFFEE and
    decreases = HeatFlow to HEAT_OF_CUP
  )
}

inv IfTouchesAndReverse {
  implies (touches Cup or touches Coffee) and (greaterThan = from HEAT_OF_COFFEE to HEAT_OF_CUP) implies (
    state = {HEAT_OF_COFFEE : DECREASING, TEMPERATURE_OF_COFFEE : DECREASING, HEAT_OF_CUP : INCREASING, TEMPERATURE_OF_CUP : INCREASING} and
    decreases = HeatFlow to HEAT_OF_COFFEE and
    increases = HeatFlow to HEAT_OF_CUP
  )
}
```