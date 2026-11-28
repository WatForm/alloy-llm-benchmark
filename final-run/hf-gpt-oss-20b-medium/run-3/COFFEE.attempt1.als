sig Thing {
  touches: one Thing,
  hasProperty: set Property
}

sig Property extends ThermalProperty {
  influences: set Property,
  state: one QuallitativeState
}

sig ThermalProperty {}

sig HEAT extends Property {
  greaterThan: lone HEAT
}

sig TEMPERATURE extends Property {}

disjoint HEAT, TEMPERATURE

sig TEMPERATURE_OF_COFFEE extends TEMPERATURE {}
sig TEMPERATURE_OF_CUP extends TEMPERATURE {}
sig HEAT_OF_COFFEE extends HEAT {}
sig HEAT_OF_CUP extends HEAT {}

sig QuallitativeState {}
one sig INCREASING, DECREASING, NOCHANGE extends QuallitativeState {}

sig Process {}

sig HeatFlow extends Process {
  increases: one HEAT,
  decreases: one HEAT
}

fact { one HeatFlow; all p: Process | p = HeatFlow }

sig ThermalThing extends Thing {}

fact { all t: Thing | t in ThermalThing }

sig Substance extends ThermalThing {}
sig Cup extends ThermalThing {}
sig Coffee extends ThermalThing {}

fact {
  one Substance; one Cup; one Coffee
  Substance = Coffee
  Cup != Coffee
  all t: ThermalThing | t = Substance + Cup + Coffee
}

fact touchesSym {
  all t: Thing | t.touches.touches = t
}

fact touchesNoSelf {
  all t: Thing | t.touches != t
}

fact hasPropertyFull {
  Coffee.hasProperty = TEMPERATURE_OF_COFFEE + HEAT_OF_COFFEE
  Cup.hasProperty = TEMPERATURE_OF_CUP + HEAT_OF_CUP
  all t: Thing | t != Coffee && t != Cup => t.hasProperty = none
}

fact influencesFull {
  HEAT_OF_COFFEE.influences = TEMPERATURE_OF_COFFEE
  HEAT_OF_CUP.influences = TEMPERATURE_OF_CUP
  all p: Property | p != HEAT_OF_COFFEE && p != HEAT_OF_CUP => p.influences = none
}

fact greaterThanNoSelf {
  all h: HEAT | h.greaterThan != h
}

fact greaterThanDiffConv {
  HEAT.greaterThan != HEAT.greaterThan.rev
}

fact touchCondition {
  all t: ThermalThing |
    ( (t.touches = Cup || t.touches = Coffee) <=>
        ( HEAT.greaterThan = HEAT_OF_COFFEE -> HEAT_OF_CUP
          || HEAT.greaterThan = HEAT_OF_CUP -> HEAT_OF_COFFEE
          || HEAT.greaterThan != (HEAT_OF_COFFEE -> HEAT_OF_CUP) + (HEAT_OF_CUP -> HEAT_OF_COFFEE) ) )
}

fact noGreaterThanWhenNotTouch {
  all t: ThermalThing |
    ( (t.touches != Cup && t.touches != Coffee) =>
            ( no HEAT.greaterThan && no HeatFlow ) )
}

fact diffLinksWhenTouch {
  all t: ThermalThing |
    ( (t.touches = Cup || t.touches = Coffee)
      && HEAT.greaterThan != (HEAT_OF_COFFEE -> HEAT_OF_CUP) + (HEAT_OF_CUP -> HEAT_OF_COFFEE) ) =>
        ( HeatFlow.increases != HEAT_OF_COFFEE + HEAT_OF_CUP
          && HeatFlow.decreases != HEAT_OF_COFFEE + HEAT_OF_CUP )
}

fact statePlusIncreasesWhenLinkCUtoCO {
  HEAT.greaterThan = HEAT_OF_CUP -> HEAT_OF_COFFEE => 
    ( HEAT_OF_COFFEE.state = INCREASING
      && TEMPERATURE_OF_COFFEE.state = INCREASING
      && HEAT_OF_CUP.state = DECREASING
      && TEMPERATURE_OF_CUP.state = DECREASING
      && HeatFlow.increases = HEAT_OF_COFFEE
      && HeatFlow.decreases = HEAT_OF_CUP )
}

fact statePlusIncreasesWhenLinkCOtoCU {
  HEAT.greaterThan = HEAT_OF_COFFEE -> HEAT_OF_CUP => 
    ( HEAT_OF_COFFEE.state = DECREASING
      && TEMPERATURE_OF_COFFEE.state = DECREASING
      && HEAT_OF_CUP.state = INCREASING
      && TEMPERATURE_OF_CUP.state = INCREASING
      && HeatFlow.decreases = HEAT_OF_COFFEE
      && HeatFlow.increases = HEAT_OF_CUP )
}