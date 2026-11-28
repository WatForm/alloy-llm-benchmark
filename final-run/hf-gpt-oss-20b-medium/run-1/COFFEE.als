abstract sig Thing {
  touches: one Thing,
  hasProperty: set Property
}

sig Property {
  influences: set Property,
  state: one QuallitativeState
}

abstract sig QuallitativeState {}

abstract sig Process {
  increases: set HEAT,
  decreases: set HEAT
}

one sig INCREASING, DECREASING, NOCHANGE extends QuallitativeState {}

abstract sig ThermalThing extends Thing {}

one sig Cup extends ThermalThing {}
one sig Coffee extends ThermalThing {}

abstract sig ThermalProperty extends Property {}

abstract sig HEAT extends ThermalProperty {
  greaterThan: lone HEAT
}

abstract sig TEMPERATURE extends ThermalProperty {}

one sig TEMPERATURE_OF_COFFEE extends TEMPERATURE {}
one sig TEMPERATURE_OF_CUP extends TEMPERATURE {}

one sig HEAT_OF_COFFEE extends HEAT {}
one sig HEAT_OF_CUP extends HEAT {}

one sig HeatFlow extends Process {}

fact {
  /* Disjointness */
  disjoint Thing, Property, QuallitativeState, Process
  disjoint HEAT, TEMPERATURE

  /* Each Thing is a ThermalThing */
  all t: Thing | t in ThermalThing

  /* Exactly one Cup and one Coffee, distinct */
  all t: ThermalThing | t = Cup or t = Coffee
  Cup != Coffee

  /* No other ThermalThing elements */
  all t: ThermalThing | t = Cup or t = Coffee

  /* hasProperty relation */
  Coffee.hasProperty = TEMPERATURE_OF_COFFEE + HEAT_OF_COFFEE
  Cup.hasProperty = TEMPERATURE_OF_CUP + HEAT_OF_CUP
  all t: Thing | t != Coffee and t != Cup implies t.hasProperty = none

  /* influences relation */
  HEAT_OF_COFFEE.influences = TEMPERATURE_OF_COFFEE
  HEAT_OF_CUP.influences = TEMPERATURE_OF_CUP
  all p: Property | p != HEAT_OF_COFFEE and p != HEAT_OF_CUP implies p.influences = none

  /* greaterThan constraints */
  all h: HEAT | h.greaterThan != h
  all h,k: HEAT | h.greaterThan = k implies k.greaterThan != h

  /* touches constraints */
  all t: Thing | t.touches != t
  all t1, t2: Thing | t1.touches = t2 implies t2.touches = t1

  /* Process cardinality */
  all p: Process | one p.increases and one p.decreases

  /* Handling absence of HeatFlow when a ThermalThing touches neither Cup nor Coffee */
  all tt: ThermalThing |
    (tt.touches != Cup and tt.touches != Coffee) implies (
      all h: HEAT | h.greaterThan = none
    )
  no Process

  /* Relation between touches and greaterThan */
  fact touchesGreaterThanRelation {
    all tt: ThermalThing |
      (tt.touches = Cup or tt.touches = Coffee) iff (
        (HEAT_OF_COFFEE.greaterThan = HEAT_OF_CUP and HEAT_OF_CUP.greaterThan = none) or
        (HEAT_OF_CUP.greaterThan = HEAT_OF_COFFEE and HEAT_OF_COFFEE.greaterThan = none) or
        not (HEAT_OF_COFFEE.greaterThan = HEAT_OF_CUP and HEAT_OF_CUP.greaterThan = HEAT_OF_COFFEE)
      )
  }

  /* If greaterThan differs from both links, increases/decreases differ from the two-link relation */
  fact diffIncreasesDecreases {
    all tt: ThermalThing |
      (tt.touches = Cup or tt.touches = Coffee) and
      not (HEAT_OF_COFFEE.greaterThan = HEAT_OF_CUP and HEAT_OF_CUP.greaterThan = HEAT_OF_COFFEE) implies (
        HeatFlow.increases <> (HEAT_OF_COFFEE + HEAT_OF_CUP) and
        HeatFlow.decreases <> (HEAT_OF_COFFEE + HEAT_OF_CUP)
      )
  }

  /* Forward greaterThan case */
  fact forwardGreaterThan {
    HEAT_OF_COFFEE.greaterThan = HEAT_OF_CUP and HEAT_OF_CUP.greaterThan = none implies (
      HEAT_OF_COFFEE.state = INCREASING and TEMPERATURE_OF_COFFEE.state = INCREASING and
      HEAT_OF_CUP.state = DECREASING and TEMPERATURE_OF_CUP.state = DECREASING and
      HeatFlow.increases = HEAT_OF_COFFEE and
      HeatFlow.decreases = HEAT_OF_CUP
    )
  }

  /* Reverse greaterThan case */
  fact reverseGreaterThan {
    HEAT_OF_CUP.greaterThan = HEAT_OF_COFFEE and HEAT_OF_COFFEE.greaterThan = none implies (
      HEAT_OF_COFFEE.state = DECREASING and TEMPERATURE_OF_COFFEE.state = DECREASING and
      HEAT_OF_CUP.state = INCREASING and TEMPERATURE_OF_CUP.state = INCREASING and
      HeatFlow.increases = HEAT_OF_CUP and
      HeatFlow.decreases = HEAT_OF_COFFEE
    )
  }

  /* Ensure HeatFlow exists when all ThermalThings touch Cup or Coffee */
  fact heatFlowExists {
    (all tt: ThermalThing | tt.touches = Cup or tt.touches = Coffee) implies some HeatFlow
  }
}