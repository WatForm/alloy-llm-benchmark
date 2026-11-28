abstract sig QuallitativeState {}
one sig INCREASING extends QuallitativeState {}
one sig DECREASING extends QuallitativeState {}
one sig NOCHANGE extends QuallitativeState {}

sig Thing {
  touches: one Thing,
  hasProperty: set Property
}

sig ThermalThing in Thing {}
one sig Substance in ThermalThing {}
one sig Cup in ThermalThing {}
one sig Coffee in ThermalThing {}

sig Property {
  influences: set Property,
  state: one QuallitativeState
}

sig ThermalProperty in Property {}
sig HEAT in ThermalProperty {
  greaterThan: lone HEAT
}
sig TEMPERATURE in ThermalProperty {}

one sig TEMPERATURE_OF_COFFEE in TEMPERATURE {}
one sig TEMPERATURE_OF_CUP in TEMPERATURE {}
one sig HEAT_OF_COFFEE in HEAT {}
one sig HEAT_OF_CUP in HEAT {}

abstract sig Process {
  increases: one HEAT,
  decreases: one HEAT
}
lone sig HeatFlow extends Process {}

fact ThingFacts {
  Thing in ThermalThing
  no iden & touches
  touches = ~touches
}

fact SubstanceIsCoffee {
  Substance = Coffee
  Cup != Coffee
}

fact PropertyFacts {
  Property in ThermalProperty
  no HEAT & TEMPERATURE
}

fact GreaterThanFacts {
  no iden & greaterThan
  greaterThan != ~greaterThan
}

fact HasPropertyAndInfluences {
  hasProperty = (Coffee -> (TEMPERATURE_OF_COFFEE + HEAT_OF_COFFEE)) + (Cup -> (TEMPERATURE_OF_CUP + HEAT_OF_CUP))
  influences = ((HEAT_OF_COFFEE -> TEMPERATURE_OF_COFFEE) + (HEAT_OF_CUP -> TEMPERATURE_OF_CUP))
}

fact NoOtherTouchesImpliesNoHeatFlow {
  (some t: ThermalThing | t.touches not in (Cup + Coffee)) implies (no greaterThan and no HeatFlow)
}

fact TouchesIffGreaterThan {
  all t: ThermalThing |
    t.touches in (Cup + Coffee) iff
      (greaterThan = (HEAT_OF_COFFEE -> HEAT_OF_CUP)
       or greaterThan = (HEAT_OF_CUP -> HEAT_OF_COFFEE)
       or greaterThan != ((HEAT_OF_COFFEE -> HEAT_OF_CUP) + (HEAT_OF_CUP -> HEAT_OF_COFFEE)))
}

fact TouchingAndGreaterThanDiffers {
  ((some t: ThermalThing | t.touches in (Cup + Coffee))
   and greaterThan != ((HEAT_OF_COFFEE -> HEAT_OF_CUP) + (HEAT_OF_CUP -> HEAT_OF_COFFEE)))
  implies
    (increases != (HeatFlow -> (HEAT_OF_COFFEE + HEAT_OF_CUP))
     and decreases != (HeatFlow -> (HEAT_OF_COFFEE + HEAT_OF_CUP)))
}

fact CupToCoffeeFlow {
  ((some t: ThermalThing | t.touches in (Cup + Coffee))
   and greaterThan = (HEAT_OF_CUP -> HEAT_OF_COFFEE))
  implies
    (HEAT_OF_COFFEE.state = INCREASING
     and TEMPERATURE_OF_COFFEE.state = INCREASING
     and HEAT_OF_CUP.state = DECREASING
     and TEMPERATURE_OF_CUP.state = DECREASING
     and increases = (HeatFlow -> HEAT_OF_COFFEE)
     and decreases = (HeatFlow -> HEAT_OF_CUP))
}

fact CoffeeToCupFlow {
  ((some t: ThermalThing | t.touches in (Cup + Coffee))
   and greaterThan = (HEAT_OF_COFFEE -> HEAT_OF_CUP))
  implies
    (HEAT_OF_COFFEE.state = DECREASING
     and TEMPERATURE_OF_COFFEE.state = DECREASING
     and HEAT_OF_CUP.state = INCREASING
     and TEMPERATURE_OF_CUP.state = INCREASING
     and decreases = (HeatFlow -> HEAT_OF_COFFEE)
     and increases = (HeatFlow -> HEAT_OF_CUP))
}