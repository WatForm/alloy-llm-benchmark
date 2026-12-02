sig Condition {}

sig Sensor {
  raise_alarm_on: set Condition
}

sig Qualification {
  conditions: set Condition
}

sig Expert {
  qualifications: set Qualification
}

sig State {
  called_experts: set Expert,
  onsite_experts: set Expert,
  current_alarms: set Condition
}

fact QualificationConstraints {
  all q: Qualification | some q.conditions
  all disj q1, q2: Qualification | q1.conditions != q2.conditions
}

fact ExpertConstraints {
  all e: Expert | some e.qualifications
}

fact StateConstraints {
  all s: State | s.current_alarms in ((s.called_experts + s.onsite_experts).qualifications).conditions
  all s: State | no s.called_experts & s.onsite_experts
  all s: State, e: s.called_experts | not (s.current_alarms in ((s.called_experts - e + s.onsite_experts).qualifications).conditions)
}