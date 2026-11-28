sig Thing {
  touches: one Thing,
  hasProperty: set Property
}

sig Property extends ThermalProperty {
  influences: set Property,
  state: one QuallitativeState
}

sig ThermalProperty {}

sig QuallitativeState {}

one sig INCREASING, DECREASING, NOCHANGE extends QuallitativeState {}

sig HEAT extends Property {
  greaterThan: lone HEAT
}

sig TEMPERATURE extends Property {}

disjoint HEAT, TEMPERATURE

sig TEMPERATURE_OF_COFFEE extends TEMPERATURE {}
sig TEMPERATURE_OF_CUP extends TEMPERATURE {}
sig HEAT_OF_COFFEE extends HEAT {}
sig HEAT_OF_CUP extends HEAT {}

sig Process {
  increases: one HEAT,
  decreases: one HEAT
}

sig HeatFlow extends Process {}

fact { one HeatFlow }

sig ThermalThing extends Thing {}

fact { all t: Thing | t in ThermalThing }

sig Substance extends ThermalThing {}
sig Cup extends ThermalThing {}
sig Coffee extends ThermalThing {}

fact {
  one Substance
  one Cup
  one Coffee
  Substance = Coffee
  Cup != Coffee
  all t: ThermalThing | t in Substance + Cup
}

fact TouchSymmetry {
  all t: Thing | t.touches.touches = t
}

fact TouchNoSelf {
  all t: Thing | t.touches != t
}

fact HasPropertyFull {
  Coffee.hasProperty = TEMPERATURE_OF_COFFEE + HEAT_OF_COFFEE
  Cup.hasProperty = TEMPERATURE_OF_CUP + HEAT_OF_CUP
  all t: Thing | t != Coffee and t != Cup implies t.hasProperty = none
}

fact InfluencesFull {
  HEAT_OF_COFFEE.influences = TEMPERATURE_OF_COFFEE
  HEAT_OF_CUP.influences = TEMPERATURE_OF_CUP
  all p: Property | p != HEAT_OF_COFFEE and p != HEAT_OF_CUP implies p.influences = none
}

fact GreaterThanNoSelf {
  all h: HEAT | h.greaterThan != h
}

fact GreaterThanDiffConv {
  HEAT.greaterThan != HEAT.greaterThan.rev
}

fact TouchCondition {
  all t: ThermalThing |
    ((t.touches = Cup or t.touches = Coffee) <=> 
     (HEAT.greaterThan = HEAT_OF_COFFEE -> HEAT_OF_CUP or
      HEAT.greaterThan = HEAT_OF_CUP -> HEAT_OF_COFFEE or
      HEAT.greaterThan != (HEAT_OF_COFFEE -> HEAT_OF_CUP + HEAT_OF_CUP -> HEAT_OF_COFFEE))
    )
}

fact NoGreaterThanWhenNotTouch {
  all t: ThermalThing |
    (t.touches != Cup and t.touches != Coffee) => (no HEAT.greaterThan and no HeatFlow)
}

fact DiffLinksWhenTouch {
  all t: ThermalThing |
    ((t.touches = Cup or t.touches = Coffee) and
     HEAT.greaterThan != (HEAT_OF_COFFEE -> HEAT_OF_CUP + HEAT_OF_CUP -> HEAT_OF_COFFEE)) =>
    (HeatFlow.increases != HeatFlow -> HEAT_OF_COFFEE + HeatFlow -> HEAT_OF_CUP or
     HeatFlow.decreases != HeatFlow -> HEAT_OF_COFFEE + HeatFlow -> HEAT_OF_CUP)
}

fact StateAndIncreasesWhenCUtoCO {
  HEAT.greaterThan = HEAT_OF_CUP -> HEAT_OF_COFFEE implies
    (HEAT_OF_COFFEE.state = INCREASING and
     TEMPERATURE_OF_COFFEE.state = INCREASING and
     HEAT_OF_CUP.state = DECREASING and
     TEMPERATURE_OF_CUP.state = DECREASING and
     HeatFlow.increases = HEAT_OF_COFFEE and
     HeatFlow.decreases = HEAT_OF_CUP)
}

fact StateAndIncreasesWhenCOtoCU {
  HEAT.greaterThan = HEAT_OF_COFFEE -> HEAT_OF_CUP implies
    (HEAT_OF_COFFEE.state = DECREASING and
     TEMPERATURE_OF_COFFEE.state = DECREASING and
     HEAT_OF_CUP.state = INCREASING and
     TEMPERATURE_OF_CUP.state = INCREASING and
     HeatFlow.decreases = HEAT_OF_COFFEE and
     HeatFlow.increases = HEAT_OF_CUP)
}