```alloy
sig Condition {
    raise_alarm_on : set(Condition)
}

sig Sensor {
    raise_alarm_on : set(Condition)
}

sig Qualification {
    conditions : set(Condition)
}

sig Expert {
    qualifications : set(Qualification)
}

sig State {
    called_experts : set(Expert)
    onsite_experts : set(Expert)
    current_alarms : set(Condition)
}

pred disjoint {
    Condition, Sensor, Qualification, Expert, State }
  always true

pred not_empty_raise_alarm_on {
    forall s : Sensor | s.raise_alarm_on.notEmpty
  always true

}

pred not_empty_conditions {
    forall q : Qualification | q.conditions.notEmpty
  always true

}

pred distinct_conditions {
    forall q1 : Qualification, q2 : Qualification | q1 != q2 implies q1.conditions != q2.conditions
  always true

}

pred not_empty_qualifications {
    forall e : Expert | e.qualifications.notEmpty
  always true

}

pred not_empty_called_experts_onsite_experts {
    forall s : State | s.called_experts.notEmpty and s.onsite_experts.notEmpty
  always true

}

pred solve_all_alarms {
    forall s : State | s.current_alarms.contains(c | c in s.conditions or c in s.called_experts)
  always true

}

pred no_overlap_experts {
    forall s : State | s.called_experts.notIntersect(s.onsite_experts)
  always true

}

pred called_experts_solve_alarms {
    forall s : State, e : Expert | e in s.called_experts implies s.current_alarms.contains(e.conditions)
  always true

}
```