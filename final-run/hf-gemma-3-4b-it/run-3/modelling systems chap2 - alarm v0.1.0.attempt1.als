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

anti-equational
    !x : Condition & !y : Condition => x.raise_alarm_on != y.raise_alarm_on

precondition
    forall s : State :
        forall e : Expert =>
            e in s.called_experts ->
                e in s.onsite_experts is false

postcondition
    forall s : State :
        forall q : Qualification =>
            q in s.qualifications ->
                s.current_alarms in q.conditions

precondition
    forall q : Qualification =>
        q.conditions != empty

postcondition
    forall s : State :
        forall e : Expert =>
            e in s.called_experts ->
                s.current_alarms in (e.qualifications intersect s.onsite_experts)

precondition
    forall s : State :
        s.current_alarms != empty

postcondition
    forall s : State :
        s.current_alarms in (s.onsite_experts.qualifications intersect s.onsite_experts)
        or
        s.current_alarms in (s.called_experts.qualifications intersect s.called_experts)
```