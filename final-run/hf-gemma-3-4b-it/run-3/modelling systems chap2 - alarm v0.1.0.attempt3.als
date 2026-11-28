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

pred not_same_conditions(q1 : Qualification, q2 : Qualification) {
    q1.conditions != q2.conditions
}

pred non_empty_qualifications {
    forall q : Qualification {
        q.conditions != {}
    }
}

pred non_empty_expert_qualifications {
    forall e : Expert {
        e.qualifications != {}
    }
}

pred onsite_experts_not_called {
    forall s : State, e : Expert {
        e in s.called_experts ->
            e not in s.onsite_experts
    }
}

pred call_experts_solve_alarms {
    forall s : State, c : Condition {
        c in s.current_alarms
        (s.called_experts intersect e.qualifications) ->
            forall e : Expert {
                e in s.called_experts
                e in e.qualifications
            }
    }
}

pred onsite_experts_solve_alarms {
    forall s : State, c : Condition {
        c in s.current_alarms
        (s.onsite_experts intersect e.qualifications) ->
            forall e : Expert {
                e in s.onsite_experts
                e in e.qualifications
            }
    }
}
```