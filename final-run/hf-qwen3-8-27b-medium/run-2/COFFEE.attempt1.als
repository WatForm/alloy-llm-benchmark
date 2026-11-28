sig Thing {}
sig Property {}
sig QuallitativeState {}
sig Process {}

fact {
  disjoint Thing, Property, QuallitativeState, Process
}

sig ThermalThing extends Thing {}
sig Substance extends ThermalThing {}
sig Cup extends ThermalThing {}
sig Coffee extends Substance {}

sig ThermalProperty extends Property {}
sig HEAT extends ThermalProperty {}
sig TEMPERATURE extends ThermalProperty {}
sig HEAT_OF_COFFEE extends HEAT {}
sig HEAT_OF_CUP extends HEAT {}
sig TEMPERATURE_OF_COFFEE extends TEMPERATURE {}
sig TEMPERATURE_OF_CUP extends TEMPERATURE {}

sig INCREASING extends QuallitativeState {}
sig DECREASING extends QuallitativeState {}
sig NOCHANGE extends QuallitativeState {}

sig HeatFlow extends Process {}

sig touches: Thing -> Thing {}
sig hasProperty: Thing -> Property {}
sig influences: Property -> Property {}
sig state: Property -> QuallitativeState {}
sig increases: Process -> HEAT {}
sig decreases: Process -> HEAT {}
sig greaterThan: HEAT -> HEAT {}

fact { Thing = ThermalThing }
fact { |Substance| = 1 }
fact { |Cup| = 1 }
fact { Coffee = Substance }
fact { |Coffee| = 1 }
fact { Substance & Cup = none }
fact { ThermalThing = Coffee + Cup }

fact { Property = ThermalProperty }
fact { HEAT & TEMPERATURE = none }
fact { |HEAT_OF_COFFEE| = 1 }
fact { |HEAT_OF_CUP| = 1 }
fact { |TEMPERATURE_OF_COFFEE| = 1 }
fact { |TEMPERATURE_OF_CUP| = 1 }
fact { HEAT_OF_COFFEE & HEAT_OF_CUP = none }
fact { TEMPERATURE_OF_COFFEE & TEMPERATURE_OF_CUP = none }

fact { QuallitativeState = INCREASING + DECREASING + NOCHANGE }
fact { |INCREASING| = 1 }
fact { |DECREASING| = 1 }
fact { |NOCHANGE| = 1 }

fact { Process = HeatFlow }

fact { all t: Thing | |t.touches| = 1 }
fact { all p: Property | |p.state| = 1 }
fact { all pr: Process | |pr.increases| = 1 }
fact { all pr: Process | |pr.decreases| = 1 }
fact { all h: HEAT | |h.greaterThan| <= 1 }

fact { touches & iden = none }
fact { touches = ~touches }

fact { greaterThan & iden = none }
fact { greaterThan & ~greaterThan = none }

fact {
  hasProperty = (Coffee -> TEMPERATURE_OF_COFFEE) + (Coffee -> HEAT_OF_COFFEE) +
                (Cup -> TEMPERATURE_OF_CUP) + (Cup -> HEAT_OF_CUP)
}

fact {
  influences = (HEAT_OF_COFFEE -> TEMPERATURE_OF_COFFEE) + (HEAT_OF_CUP -> TEMPERATURE_OF_CUP)
}

fact {
  (some t: ThermalThing | t.touches & (Cup + Coffee) = none) =>
    greaterThan = none && Process = none
}

fact {
  all t: ThermalThing |
    (t.touches & (Cup + Coffee) != none) iff
      (greaterThan = (HEAT_OF_COFFEE -> HEAT_OF_CUP) ||
       greaterThan = (HEAT_OF_CUP -> HEAT_OF_COFFEE) ||
       greaterThan != (HEAT_OF_COFFEE -> HEAT_OF_CUP) + (HEAT_OF_CUP -> HEAT_OF_COFFEE))
}

fact {
  (some t: ThermalThing | t.touches & (Cup + Coffee) != none) &&
  (greaterThan != (HEAT_OF_COFFEE -> HEAT_OF_CUP) + (HEAT_OF_CUP -> HEAT_OF_COFFEE)) =>
    increases != (HeatFlow -> HEAT_OF_COFFEE) + (HeatFlow -> HEAT_OF_CUP) &&
    decreases != (HeatFlow -> HEAT_OF_COFFEE) + (HeatFlow -> HEAT_OF_CUP)
}

fact {
  (some t: ThermalThing | t.touches & (Cup + Coffee) != none) &&
  (greaterThan = (HEAT_OF_CUP -> HEAT_OF_COFFEE)) =>
    state = (HEAT_OF_COFFEE -> INCREASING) + (TEMPERATURE_OF_COFFEE -> INCREASING) +
            (HEAT_OF_CUP -> DECREASING) + (TEMPERATURE_OF_CUP -> DECREASING) &&
    increases = HeatFlow -> HEAT_OF_COFFEE &&
    decreases = HeatFlow -> HEAT_OF_CUP
}

fact {
  (some t: ThermalThing | t.touches & (Cup + Coffee) != none) &&
  (greaterThan = (HEAT_OF_COFFEE -> HEAT_OF_CUP)) =>
    state = (HEAT_OF_COFFEE -> DECREASING) + (TEMPERATURE_OF_COFFEE -> DECREASING) +
            (HEAT_OF_CUP -> INCREASING) + (TEMPERATURE_OF_CUP -> INCREASING) &&
    decreases = HeatFlow -> HEAT_OF_COFFEE &&
    increases = HeatFlow -> HEAT_OF_CUP
}