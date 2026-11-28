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
    called_experts: set Expert
    onsite_experts: set Expert
    current_alarms: set Condition
}

fact {
    all q: Qualification | some q.conditions
    all e: Expert | some e.qualifications
    all q1, q2: Qualification | q1 != q2 implies q1.conditions != q2.conditions
    all s: State | no (s.called_experts & s.onsite_experts)
    all s: State |
        s.current_alarms in ((s.called_experts + s.onsite_experts).qualifications).conditions
    all s: State |
        all e: s.called_experts |
            some a: s.current_alarms |
                a not in (((s.called_experts - e) + s.onsite_experts).qualifications).conditions
}