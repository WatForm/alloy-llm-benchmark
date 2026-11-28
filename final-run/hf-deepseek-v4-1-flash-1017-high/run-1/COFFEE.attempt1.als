abstract sig QuallitativeState {}
one sig INCREASING extends QuallitativeState {}
one sig DECREASING extends QuallitativeState {}
one sig NOCHANGE extends QuallitativeState {}

abstract sig Property {
  influences: set Property,
  state: one QuallitativeState
}

sig ThermalProperty extends Property {}
sig HEAT extends ThermalProperty {
  greaterThan: set HEAT
}
sig TEMPERATURE extends ThermalProperty {}
one sig TEMPERATURE_OF_COFFEE extends TEMPERATURE {}
one sig TEMPERATURE_OF_CUP extends TEMPERATURE {}
one sig HEAT_OF_COFFEE extends HEAT {}
one sig HEAT_OF_CUP extends HEAT {}

abstract sig Thing {
  touches: one Thing,
  hasProperty: set Property
}
abstract sig ThermalThing extends Thing {}
one sig Cup extends ThermalThing {}
sig Substance extends ThermalThing {}
one sig Coffee extends Substance {}
fact oneSubstance { one Substance }

abstract sig Process {
  increases: one HEAT,
  decreases: one HEAT
}
one sig HeatFlow extends Process {}

fact completeHasProperty {
  hasProperty = (Coffee -> TEMPERATURE_OF_COFFEE) +
                 (Coffee -> HEAT_OF_COFFEE) +
                 (Cup -> TEMPERATURE_OF_CUP) +
                 (Cup -> HEAT_OF_CUP)
}

fact completeInfluences {
  influences = (HEAT_OF_COFFEE -> TEMPERATURE_OF_COFFEE) +
               (HEAT_OF_CUP -> TEMPERATURE_OF_CUP)
}

fact greaterThanConstraints {
  all h: HEAT | lone h.greaterThan
  no (iden & greaterThan)
  greaterThan != ~greaterThan
}

fact touchesConstraints {
  no (iden & touches)
  touches = ~touches
}

fact isolatedCase {
  (some t: ThermalThing | !(t.touches in (Cup + Coffee))) =>
    (no greaterThan && no HeatFlow)
}

fact touchesTargetIff {
  all t: ThermalThing |
    (t.touches in (Cup + Coffee)) <=>
      (greaterThan = (HEAT_OF_COFFEE -> HEAT_OF_CUP) ||
       greaterThan = (HEAT_OF_CUP -> HEAT_OF_COFFEE) ||
       greaterThan != ((HEAT_OF_COFFEE -> HEAT_OF_CUP) +
                       (HEAT_OF_CUP -> HEAT_OF_COFFEE)))
}

fact increasesDecreasesNotBothLinks {
  all t: ThermalThing |
    (((t.touches in (Cup + Coffee)) &&
      greaterThan != ((HEAT_OF_COFFEE -> HEAT_OF_CUP) +
                      (HEAT_OF_CUP -> HEAT_OF_COFFEE))) =>
       (increases != ((HeatFlow -> HEAT_OF_COFFEE) +
                      (HeatFlow -> HEAT_OF_CUP)) &&
        decreases != ((HeatFlow -> HEAT_OF_COFFEE) +
                      (HeatFlow -> HEAT_OF_CUP))))
}

fact greaterThanCupToCoffeeCase {
  all t: ThermalThing |
    (((t.touches in (Cup + Coffee)) &&
      greaterThan = (HEAT_OF_CUP -> HEAT_OF_COFFEE)) =>
       (HEAT_OF_COFFEE.state = INCREASING &&
        TEMPERATURE_OF_COFFEE.state = INCREASING &&
        HEAT_OF_CUP.state = DECREASING &&
        TEMPERATURE_OF_CUP.state = DECREASING &&
        increases = (HeatFlow -> HEAT_OF_COFFEE) &&
        decreases = (HeatFlow -> HEAT_OF_CUP)))
}

fact greaterThanCoffeeToCupCase {
  all t: ThermalThing |
    (((t.touches in (Cup + Coffee)) &&
      greaterThan = (HEAT_OF_COFFEE -> HEAT_OF_CUP)) =>
       (HEAT_OF_COFFEE.state = DECREASING &&
        TEMPERATURE_OF_COFFEE.state = DECREASING &&
        HEAT_OF_CUP.state = INCREASING &&
        TEMPERATURE_OF_CUP.state = INCREASING &&
        decreases = (HeatFlow -> HEAT_OF_COFFEE) &&
        increases = (HeatFlow -> HEAT_OF_CUP)))
}