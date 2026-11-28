sig QuallitativeState {}

one sig INCREASING, DECREASING, NOCHANGE extends QuallitativeState {}

abstract sig Thing {
  touches : one Thing,
  hasProperty : set Property
}

abstract sig Property {
  influences : set Property,
  state : one QuallitativeState
}

abstract sig ThermalThing extends Thing {}

one sig Substance, Cup extends ThermalThing {}

one sig Coffee extends Substance {}

abstract sig ThermalProperty extends Property {}

sig HEAT extends ThermalProperty {
  greaterThan : lone HEAT
}

sig TEMPERATURE extends ThermalProperty {}

one sig HEAT_OF_COFFEE, HEAT_OF_CUP extends HEAT {}

one sig TEMPERATURE_OF_COFFEE, TEMPERATURE_OF_CUP extends TEMPERATURE {}

abstract sig Process {
  increases : one HEAT,
  decreases : one HEAT
}

one sig HeatFlow extends Process {}

fact TouchesConstraints {
  no iden & touches
  touches = ~touches
}

fact GreaterThanConstraints {
  no iden & greaterThan
  greaterThan != ~greaterThan
}

fact HasPropertyConstraint {
  hasProperty = (Coffee -> TEMPERATURE_OF_COFFEE)
              + (Coffee -> HEAT_OF_COFFEE)
              + (Cup -> TEMPERATURE_OF_CUP)
              + (Cup -> HEAT_OF_CUP)
}

fact InfluencesConstraint {
  influences = (HEAT_OF_COFFEE -> TEMPERATURE_OF_COFFEE)
             + (HEAT_OF_CUP -> TEMPERATURE_OF_CUP)
}

fact IsolationImpliesNoFlow {
  (some t : ThermalThing | t.touches not in Cup + Coffee)
    implies (no greaterThan and no HeatFlow)
}

fact TouchesTargetIffGreaterThan {
  all t : ThermalThing |
    (t.touches in Cup + Coffee) iff
      (greaterThan = (HEAT_OF_COFFEE -> HEAT_OF_CUP)
        or greaterThan = (HEAT_OF_CUP -> HEAT_OF_COFFEE)
        or greaterThan != ((HEAT_OF_COFFEE -> HEAT_OF_CUP) + (HEAT_OF_CUP -> HEAT_OF_COFFEE)))
}

fact NotBothLinks {
  all t : ThermalThing |
    ((t.touches in Cup + Coffee)
      and greaterThan != ((HEAT_OF_COFFEE -> HEAT_OF_CUP) + (HEAT_OF_CUP -> HEAT_OF_COFFEE)))
    implies ((increases != ((HeatFlow -> HEAT_OF_COFFEE) + (HeatFlow -> HEAT_OF_CUP)))
      and (decreases != ((HeatFlow -> HEAT_OF_COFFEE) + (HeatFlow -> HEAT_OF_CUP))))
}

fact CupHeatGreater {
  all t : ThermalThing |
    ((t.touches in Cup + Coffee)
      and greaterThan = (HEAT_OF_CUP -> HEAT_OF_COFFEE))
    implies (HEAT_OF_COFFEE.state = INCREASING
      and TEMPERATURE_OF_COFFEE.state = INCREASING
      and HEAT_OF_CUP.state = DECREASING
      and TEMPERATURE_OF_CUP.state = DECREASING
      and increases = (HeatFlow -> HEAT_OF_COFFEE)
      and decreases = (HeatFlow -> HEAT_OF_CUP))
}

fact CoffeeHeatGreater {
  all t : ThermalThing |
    ((t.touches in Cup + Coffee)
      and greaterThan = (HEAT_OF_COFFEE -> HEAT_OF_CUP))
    implies (HEAT_OF_COFFEE.state = DECREASING
      and TEMPERATURE_OF_COFFEE.state = DECREASING
      and HEAT_OF_CUP.state = INCREASING
      and TEMPERATURE_OF_CUP.state = INCREASING
      and decreases = (HeatFlow -> HEAT_OF_COFFEE)
      and increases = (HeatFlow -> HEAT_OF_CUP))
}