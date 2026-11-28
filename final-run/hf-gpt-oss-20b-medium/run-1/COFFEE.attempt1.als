abstract sig Thing {
  touches: one Thing,
  hasProperty: set Property
}

sig Property {
  influences: set Property,
  state: one QuallitativeState
}

abstract sig QuallitativeState {}
one sig INCREASING, DECREASING, NOCHANGE extends QuallitativeState {}

sig Process {
  increases: set HEAT,
  decreases: set HEAT
}

sig HEAT extends Property {
  greaterThan: lone HEAT
}

sig TEMPERATURE extends Property {}

sig ThermalThing extends Thing {}

one sig Cup extends ThermalThing {}
one sig Coffee extends ThermalThing {}

one sig HEAT_OF_COFFEE extends HEAT {}
one sig HEAT_OF_CUP extends HEAT {}

one sig TEMPERATURE_OF_COFFEE extends TEMPERATURE {}
one sig TEMPERATURE_OF_CUP extends TEMPERATURE {}

fact {
  /* Disjointness constraints */
  disjoint HEAT, TEMPERATURE
  all h: HEAT | h.greaterThan != h
  no h,k: HEAT | h.greaterThan = k and k.greaterThan = h

  /* Touches symmetry and uniqueness */
  all t: Thing | t.touches != t
  all t1, t2: Thing | (t1.touches = t2) implies (t2.touches = t1)

  /* hasProperty is exactly the pairs described */
  Coffee.hasProperty = TEMPERATURE_OF_COFFEE + HEAT_OF_COFFEE
  Cup.hasProperty = TEMPERATURE_OF_CUP + HEAT_OF_CUP
  all t: Thing | t != Coffee and t != Cup implies t.hasProperty = none

  /* influences relation */
  HEAT_OF_COFFEE.influences = TEMPERATURE_OF_COFFEE
  HEAT_OF_CUP.influences = TEMPERATURE_OF_CUP
  all p: Property | p = HEAT_OF_COFFEE or p = HEAT_OF_CUP implies p.influences = p.influences
  all p: Property | p != HEAT_OF_COFFEE and p != HEAT_OF_CUP implies p.influences = none

  /* State assignment constraints */
  /* Case: greaterThan = HEAT_OF_COFFEE -> HEAT_OF_CUP */
  (HEAT_OF_COFFEE.greaterThan = HEAT_OF_CUP and HEAT_OF_CUP.greaterThan = none) implies (
    HEAT_OF_COFFEE.state = INCREASING and TEMPERATURE_OF_COFFEE.state = INCREASING and
    HEAT_OF_CUP.state = DECREASING and TEMPERATURE_OF_CUP.state = DECREASING
  )
  /* Case: greaterThan = HEAT_OF_CUP -> HEAT_OF_COFFEE */
  (HEAT_OF_CUP.greaterThan = HEAT_OF_COFFEE and HEAT_OF_COFFEE.greaterThan = none) implies (
    HEAT_OF_COFFEE.state = DECREASING and TEMPERATURE_OF_COFFEE.state = DECREASING and
    HEAT_OF_CUP.state = INCREASING and TEMPERATURE_OF_CUP.state = INCREASING
  )

  /* Process relations */
  one sig HeatFlow extends Process {}
  /* Each Process has exactly one Heat element via increases and decreases */
  all p: Process | one p.increases and one p.decreases


  /* Touches vs greaterThan relationship */
  all tt: ThermalThing |
    (tt.touches = Cup or tt.touches = Coffee) <=>
    (HEAT_OF_COFFEE.greaterThan = HEAT_OF_CUP or
     HEAT_OF_CUP.greaterThan = HEAT_OF_COFFEE or
     !(HEAT_OF_COFFEE.greaterThan = HEAT_OF_CUP and HEAT_OF_CUP.greaterThan = HEAT_OF_COFFEE))

  /* If a ThermalThing touches Cup or Coffee and greaterThan differs from both named links,
     then increases and decreases differ from the two-link relation. */
  all p: Process |
    ((p.touches = Cup or p.touches = Coffee) and
     not (HEAT_OF_COFFEE.greaterThan = HEAT_OF_CUP) and
     not (HEAT_OF_CUP.greaterThan = HEAT_OF_COFFEE)) implies (
       p.increases != p -> HEAT_OF_COFFEE &&
       p.increases != p -> HEAT_OF_CUP &&
       p.decreases != p -> HEAT_OF_COFFEE &&
       p.decreases != p -> HEAT_OF_CUP
     )

  /* If greaterThan consists exactly of the link from HEAT_OF_COFFEE to HEAT_OF_CUP,
     then the relation increases & decreases are as specified. */
  all p: Process |
    (HEAT_OF_COFFEE.greaterThan = HEAT_OF_CUP and HEAT_OF_CUP.greaterThan = none) implies (
       p.increases = p -> HEAT_OF_COFFEE and
       p.decreases = p -> HEAT_OF_CUP
    )

  /* If greaterThan consists exactly of the link from HEAT_OF_CUP to HEAT_OF_COFFEE,
     then the relation increases & decreases are as specified. */
  all p: Process |
    (HEAT_OF_CUP.greaterThan = HEAT_OF_COFFEE and HEAT_OF_COFFEE.greaterThan = none) implies (
       p.increases = p -> HEAT_OF_CUP and
       p.decreases = p -> HEAT_OF_COFFEE
    )
}