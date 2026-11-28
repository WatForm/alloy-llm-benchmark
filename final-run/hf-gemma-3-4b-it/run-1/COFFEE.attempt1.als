```alloy
sig Thing extends {
  touches : Thing
  hasProperty : Property
}

sig Property extends {
  influences : Property
  state : QualitativeState
}

sig QualitativeState {
  INCREASING
  DECREASING
  NOCHANGE
}

sig Process {
  increases : Heat
  decreases : Heat
}

sig Heat {
  greaterThan : Heat
}

sig Substance {
  Coffee : Heat
}

sig Cup extends ThermalThing {
  TEMPERATURE_OF_CUP : Temperature
  HEAT_OF_CUP : Heat
}

sig Coffee extends Substance {
  TEMPERATURE_OF_COFFEE : Temperature
  HEAT_OF_COFFEE : Heat
}

sig Temperature {
  TEMPERATURE_OF_COFFEE
  TEMPERATURE_OF_CUP
}

sig HeatProperty extends ThermalProperty {
  HEAT
  TEMPERATURE
}

sig HeatFlow extends Process {
  HEAT_OF_COFFEE
  HEAT_OF_CUP
}

sig ThermalThing {
  touches : Cup | Coffee
}

sig ThermalProperty {
  HEAT
  TEMPERATURE
}

// Relations
refl touches : Thing -> Thing
refl hasProperty : Thing -> Property
refl influences : Property -> Property
refl state : QualitativeState
refl increases : Process -> Heat
refl decreases : Process -> Heat
refl greaterThan : Heat -> Heat

// Constraints

all p : Property where p != null implies exists(state : QualitativeState) such that p.state = state

all t : Thing where t != null implies t.touches = Cup | Coffee

all t : Thing where t != null implies (t.touches = Cup /\ t.touches = Coffee) || (t.touches = Cup \/ t.touches = Coffee)

all ht : Heat where ht != null implies exists(hv : Heat) such that ht.greaterThan = hv /\ hv.greaterThan = ht

all ht : Heat where ht != null implies ht.greaterThan != ht.converse

all p : Process where p != null implies exists(h_inc : Heat) /\ exists(h_dec : Heat) such that p.increases = h_inc /\ p.decreases = h_dec

all t : Thing where t != null implies (t.touches = Cup /\ t.touches = Coffee) =>
  (exists(g : Heat) such that t.greaterThan = g /\ (g.greaterThan = HeatFlow /\ HeatFlow.greaterThan = g) ||
   exists(g : Heat) such that t.greaterThan = g /\ g.greaterThan = HeatFlow.converse ||
   (t.greaterThan = HeatFlow /\ HeatFlow.greaterThan = t.greaterThan) )

all t : Thing where t != null implies (t.touches = Cup /\ t.touches = Coffee) =>
  (t.greaterThan = HeatFlow /\ HeatFlow.greaterThan = t.greaterThan) =>
    (t.state = INCREASING /\ t.state.state = INCREASING /\ HeatFlow.state = INCREASING)

all t : Thing where t != null implies (t.touches = Cup /\ t.touches = Coffee) =>
  (t.greaterThan = HeatFlow /\ HeatFlow.greaterThan = t.greaterThan) =>
    (t.state = DECREASING /\ t.state.state = DECREASING /\ HeatFlow.state = DECREASING)

all t : Thing where t != null implies (t.touches = Cup /\ t.touches = Coffee) =>
  (t.greaterThan = HeatFlow /\ HeatFlow.greaterThan = t.greaterThan) =>
    (t.state = INCREASING /\ t.state.state = INCREASING /\ HeatFlow.state = DECREASING)

all t : Thing where t != null implies (t.touches = Cup /\ t.touches = Coffee) =>
  (t.greaterThan = HeatFlow /\ HeatFlow.greaterThan = t.greaterThan) =>
    (t.state = DECREASING /\ t.state.state = DECREASING /\ HeatFlow.state = INCREASING)

all x : Substance where x != null implies x.Coffee = Coffee

all c : Cup where c != null implies c.TEMPERATURE_OF_CUP = Temperature /\ c.HEAT_OF_CUP = Heat

all co : Coffee where co != null implies co.TEMPERATURE_OF_COFFEE = Temperature /\ co.HEAT_OF_COFFEE = Heat
```