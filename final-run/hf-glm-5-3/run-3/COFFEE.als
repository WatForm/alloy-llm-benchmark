module thermos

sig Thing {
  touches : one Thing,
  hasProperty : set Property
}

sig Property {
  influences : set Property,
  state : one QuallitativeState
}

abstract sig QuallitativeState {}

one sig INCREASING, DECREASING, NOCHANGE extends QuallitativeState {}

sig Process {
  increases : one HEAT,
  decreases : one HEAT
}

lone sig HeatFlow in Process {}

sig ThermalThing in Thing {}

sig ThermalProperty in Property {}

one sig Substance, Cup in ThermalThing {}

one sig Coffee in Substance {}

sig HEAT in ThermalProperty {
  greaterThan : lone HEAT
}

sig TEMPERATURE in ThermalProperty {}

one sig HEAT_OF_COFFEE, HEAT_OF_CUP in HEAT {}

one sig TEMPERATURE_OF_COFFEE, TEMPERATURE_OF_CUP in TEMPERATURE {}

fact DisjointHeatTemperature {
  no (HEAT & TEMPERATURE)
}

fact ThingIsThermalThing {
  Thing = ThermalThing
}

fact PropertyIsThermalProperty {
  Property = ThermalProperty
}

fact HeatFlowIsOnlyProcess {
  Process = HeatFlow
}

fact TouchesConstraints {
  no (iden & touches)
  touches = ~touches
}

fact GreaterThanConstraints {
  no (iden & greaterThan)
  greaterThan != ~greaterThan
}

fact HasPropertyComplete {
  hasProperty = (Coffee -> TEMPERATURE_OF_COFFEE)
    + (Coffee -> HEAT_OF_COFFEE)
    + (Cup -> TEMPERATURE_OF_CUP)
    + (Cup -> HEAT_OF_CUP)
}

fact InfluencesComplete {
  influences = (HEAT_OF_COFFEE -> TEMPERATURE_OF_COFFEE)
    + (HEAT_OF_CUP -> TEMPERATURE_OF_CUP)
}

fact NoTouchImpliesNoFlow {
  (some t : ThermalThing | t.touches not in Cup + Coffee)
    implies (no greaterThan and no HeatFlow)
}

fact TouchIffGreater {
  all t : ThermalThing |
    (t.touches in Cup + Coffee) iff (
      (greaterThan = (HEAT_OF_COFFEE -> HEAT_OF_CUP))
      or (greaterThan = (HEAT_OF_CUP -> HEAT_OF_COFFEE))
      or (greaterThan != (HEAT_OF_COFFEE -> HEAT_OF_CUP + HEAT_OF_CUP -> HEAT_OF_COFFEE))
    )
}

fact TouchAndNotBothLinks {
  all t : ThermalThing |
    (t.touches in Cup + Coffee
      and greaterThan != (HEAT_OF_COFFEE -> HEAT_OF_CUP + HEAT_OF_CUP -> HEAT_OF_COFFEE))
    implies (
      increases != (HeatFlow -> HEAT_OF_COFFEE + HeatFlow -> HEAT_OF_CUP)
      and decreases != (HeatFlow -> HEAT_OF_COFFEE + HeatFlow -> HEAT_OF_CUP)
    )
}

fact TouchAndReverseLink {
  all t : ThermalThing |
    (t.touches in Cup + Coffee
      and greaterThan = (HEAT_OF_CUP -> HEAT_OF_COFFEE))
    implies (
      HEAT_OF_COFFEE.state = INCREASING
      and TEMPERATURE_OF_COFFEE.state = INCREASING
      and HEAT_OF_CUP.state = DECREASING
      and TEMPERATURE_OF_CUP.state = DECREASING
      and increases = (HeatFlow -> HEAT_OF_COFFEE)
      and decreases = (HeatFlow -> HEAT_OF_CUP)
    )
}

fact TouchAndForwardLink {
  all t : ThermalThing |
    (t.touches in Cup + Coffee
      and greaterThan = (HEAT_OF_COFFEE -> HEAT_OF_CUP))
    implies (
      HEAT_OF_COFFEE.state = DECREASING
      and TEMPERATURE_OF_COFFEE.state = DECREASING
      and HEAT_OF_CUP.state = INCREASING
      and TEMPERATURE_OF_CUP.state = INCREASING
      and decreases = (HeatFlow -> HEAT_OF_COFFEE)
      and increases = (HeatFlow -> HEAT_OF_CUP)
    )
}