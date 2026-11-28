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

inv disjoint (Condition, Sensor, Qualification, Expert, State)

inv forall s : Sensor | s.raise_alarm_on.notEmpty

inv forall q : Qualification | q.conditions.notEmpty

inv forall q1 : Qualification, q2 : Qualification | q1 != q2 implies q1.conditions != q2.conditions

inv forall e : Expert | e.qualifications.notEmpty

inv forall s : State | s.called_experts.notEmpty and s.onsite_experts.notEmpty

inv forall s : State | s.current_alarms is in (qualifications of s.onsite_experts) or s.current_alarms is in (qualifications of s.called_experts)

inv forall s : State, e : Expert | e in s.called_experts implies e not in s.onsite_experts

inv forall s : State, e : Expert | e in s.called_experts | s.current_alarms.notEmpty
```