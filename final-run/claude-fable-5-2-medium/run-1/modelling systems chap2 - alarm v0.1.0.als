sig Condition {}

sig Sensor {
  raise_alarm_on: set Condition
}

sig Qualification {
  conditions: some Condition
}

sig Expert {
  qualifications: some Qualification
}

sig State {
  called_experts: set Expert,
  onsite_experts: set Expert,
  current_alarms: set Condition
}

fact DistinctQualifications {
  all disj q1, q2: Qualification | q1.conditions != q2.conditions
}

pred canSolveAll[s: State, es: set Expert] {
  s.current_alarms in es.qualifications.conditions
}

fact AllAlarmsSolvable {
  all s: State | canSolveAll[s, s.onsite_experts + s.called_experts]
}

fact CalledNotOnsite {
  all s: State | no s.called_experts & s.onsite_experts
}

fact NoUnnecessaryCalledExperts {
  all s: State, e: s.called_experts |
    not canSolveAll[s, (s.onsite_experts + s.called_experts) - e]
}