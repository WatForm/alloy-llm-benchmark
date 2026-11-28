module alarm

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
  called_experts: set Expert
  onsite_experts: set Expert
  current_alarms: set Condition
}

fact disjointSets {
  disjoint Condition, Sensor, Qualification, Expert, State
}

fact UniqueQualificationConditionSets {
  all q1, q2: Qualification |
    q1 != q2 implies q1.conditions != q2.conditions
}

fact SolveAllAlarms {
  all s: State |
    all c: s.current_alarms |
      some e: (s.called_experts + s.onsite_experts) |
        c in e.qualifications.conditions
}

fact NoExpertInBoth {
  all s: State |
    no (s.called_experts & s.onsite_experts)
}

fact MinimizeCalledExperts {
  all s: State |
    all e: s.called_experts |
      some c: s.current_alarms |
        all e2: ((s.called_experts - e) + s.onsite_experts) |
          c not in e2.qualifications.conditions
}