abstract sig Thing {}
abstract sig Property {}
abstract sig QuallitativeState {}
abstract sig Process {}

one sig INCREASING, DECREASING, NOCHANGE extends QuallitativeState {}

sig Thing {
  touches: one Thing,
  hasProperty: set Property
}

sig Property {
  influences: set Property,
  state: one QuallitativeState
}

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

sig Process {
  increases: one HEAT,
  decreases: one HEAT
}

sig HeatFlow extends Process {}

fact {
  // touches: no self links, symmetric
  all t: Thing | t.touches != t
  all t1, t2: Thing | (t1.touches = t2) implies (t2.touches = t1)

  // hasProperty exact
  Coffee.hasProperty = TEMPERATURE_OF_COFFEE + HEAT_OF_COFFEE
  Cup.hasProperty = TEMPERATURE_OF_CUP + HEAT_OF_CUP

  // influences exact
  HEAT_OF_COFFEE.influences = TEMPERATURE_OF_COFFEE
  HEAT_OF_CUP.influences = TEMPERATURE_OF_CUP
  all p: Property | p != HEAT_OF_COFFEE && p != HEAT_OF_CUP implies p.influences = none

  // greaterThan rules
  all h: HEAT | h.greaterThan != h
  all h, k: HEAT | h.greaterThan = k && k.greaterThan = h implies false

  // Process cardinality
  all p: Process | one p.increases && one p.decreases

  // If any ThermalThing touches neither Cup nor Coffee
  all t: ThermalThing | (t.touches != Cup && t.touches != Coffee) implies (
    all h: HEAT | h.greaterThan = none && no HeatFlow
  )

  // Touches equivalence
  all t: ThermalThing |
    (t.touches = Cup || t.touches = Coffee) iff (
      (HEAT_OF_COFFEE.greaterThan = HEAT_OF_CUP && HEAT_OF_CUP.greaterThan = none) ||
      (HEAT_OF_CUP.greaterThan = HEAT_OF_COFFEE && HEAT_OF_COFFEE.greaterThan = none) ||
      (HEAT_OF_COFFEE.greaterThan != HEAT_OF_CUP || HEAT_OF_CUP.greaterThan != HEAT_OF_COFFEE)
    )

  // If touches and greaterThan differs from both-direction link
  all t: ThermalThing |
    (t.touches = Cup || t.touches = Coffee) &&
    !(HEAT_OF_COFFEE.greaterThan = HEAT_OF_CUP && HEAT_OF_CUP.greaterThan = HEAT_OF_COFFEE) implies
      not (HeatFlow.increases = HEAT_OF_COFFEE && HeatFlow.decreases = HEAT_OF_CUP)

  // Case: greaterThan from HEAT_OF_CUP to HEAT_OF_COFFEE
  all t: ThermalThing |
    (t.touches = Cup || t.touches = Coffee) &&
    (HEAT_OF_CUP.greaterThan = HEAT_OF_COFFEE && HEAT_OF_COFFEE.greaterThan = none) implies (
      HEAT_OF_COFFEE.state = INCREASING && TEMPERATURE_OF_COFFEE.state = INCREASING &&
      HEAT_OF_CUP.state = DECREASING && TEMPERATURE_OF_CUP.state = DECREASING &&
      HeatFlow.increases = HEAT_OF_COFFEE && HeatFlow.decreases = HEAT_OF_CUP
    )

  // Case: greaterThan from HEAT_OF_COFFEE to HEAT_OF_CUP
  all t: ThermalThing |
    (t.touches = Cup || t.touches = Coffee) &&
    (HEAT_OF_COFFEE.greaterThan = HEAT_OF_CUP && HEAT_OF_CUP.greaterThan = none) implies (
      HEAT_OF_COFFEE.state = DECREASING && TEMPERATURE_OF_COFFEE.state = DECREASING &&
      HEAT_OF_CUP.state = INCREASING && TEMPERATURE_OF_CUP.state = INCREASING &&
      HeatFlow.increases = HEAT_OF_CUP && HeatFlow.decreases = HEAT_OF_COFFEE
    )
}