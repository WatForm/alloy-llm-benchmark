sig Thing {
    touches: one Thing,
    hasProperty: set Property
}

sig Property {
    influences: set Property,
    state: one QuallitativeState
}

sig QuallitativeState {}

one sig INCREASING extends QuallitativeState {}
one sig DECREASING extends QuallitativeState {}
one sig NOCHANGE extends QuallitativeState {}

fact {
    QuallitativeState = INCREASING + DECREASING + NOCHANGE
}

sig ThermalThing extends Thing {}
sig Substance extends ThermalThing {}
one sig Cup extends ThermalThing {}
one sig Coffee extends Substance {}

fact {
    Thing in ThermalThing and
    ThermalThing = Cup + Substance and
    Substance = Coffee
}

sig ThermalProperty extends Property {}
sig HEAT extends ThermalProperty {
    greaterThan: lone HEAT
}
sig TEMPERATURE extends ThermalProperty {}

one sig TEMPERATURE_OF_COFFEE extends TEMPERATURE {}
one sig TEMPERATURE_OF_CUP extends TEMPERATURE {}
one sig HEAT_OF_COFFEE extends HEAT {}
one sig HEAT_OF_CUP extends HEAT {}

fact {
    Property in ThermalProperty and
    no (HEAT & TEMPERATURE)
}

sig Process {
    increases: one HEAT,
    decreases: one HEAT
}
lone sig HeatFlow extends Process {}

fact {
    Process = HeatFlow
}

fact {
    hasProperty =
      (Coffee -> TEMPERATURE_OF_COFFEE) +
      (Coffee -> HEAT_OF_COFFEE) +
      (Cup -> TEMPERATURE_OF_CUP) +
      (Cup -> HEAT_OF_CUP)
}

fact {
    influences =
      (HEAT_OF_COFFEE -> TEMPERATURE_OF_COFFEE) +
      (HEAT_OF_CUP -> TEMPERATURE_OF_CUP)
}

fact {
    no (iden & touches) and
    touches = ~touches
}

fact {
    no (iden & greaterThan) and
    greaterThan != ~greaterThan
}

fact {
    (some t: ThermalThing | no (t.touches & (Cup + Coffee))) implies
    (no greaterThan and no HeatFlow)
}

fact {
    all t: ThermalThing |
      ((t.touches in (Cup + Coffee)) iff
        (
          greaterThan = (HEAT_OF_COFFEE -> HEAT_OF_CUP) or
          greaterThan = (HEAT_OF_CUP -> HEAT_OF_COFFEE) or
          greaterThan != ((HEAT_OF_COFFEE -> HEAT_OF_CUP) + (HEAT_OF_CUP -> HEAT_OF_COFFEE))
        )
      )
}

fact {
    all t: ThermalThing |
      (
        (t.touches in (Cup + Coffee)) and
        greaterThan != ((HEAT_OF_COFFEE -> HEAT_OF_CUP) + (HEAT_OF_CUP -> HEAT_OF_COFFEE))
      ) implies
      (
        increases != ((HeatFlow -> HEAT_OF_COFFEE) + (HeatFlow -> HEAT_OF_CUP)) and
        decreases != ((HeatFlow -> HEAT_OF_COFFEE) + (HeatFlow -> HEAT_OF_CUP))
      )
}

fact {
    all t: ThermalThing |
      (
        (t.touches in (Cup + Coffee)) and
        greaterThan = (HEAT_OF_CUP -> HEAT_OF_COFFEE)
      ) implies
      (
        HEAT_OF_COFFEE.state = INCREASING and
        TEMPERATURE_OF_COFFEE.state = INCREASING and
        HEAT_OF_CUP.state = DECREASING and
        TEMPERATURE_OF_CUP.state = DECREASING and
        increases = (HeatFlow -> HEAT_OF_COFFEE) and
        decreases = (HeatFlow -> HEAT_OF_CUP)
      )
}

fact {
    all t: ThermalThing |
      (
        (t.touches in (Cup + Coffee)) and
        greaterThan = (HEAT_OF_COFFEE -> HEAT_OF_CUP)
      ) implies
      (
        HEAT_OF_COFFEE.state = DECREASING and
        TEMPERATURE_OF_COFFEE.state = DECREASING and
        HEAT_OF_CUP.state = INCREASING and
        TEMPERATURE_OF_CUP.state = INCREASING and
        decreases = (HeatFlow -> HEAT_OF_COFFEE) and
        increases = (HeatFlow -> HEAT_OF_CUP)
      )
}