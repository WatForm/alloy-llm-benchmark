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
    // Each Qualification has a non-empty set of Conditions
    all q: Qualification | some q.conditions

    // Each Expert has a non-empty set of Qualifications
    all e: Expert | some e.qualifications

    // Two different Qualifications cannot have exactly the same set of Conditions
    all q1, q2: Qualification | q1 != q2 implies q1.conditions != q2.conditions

    // No Expert is in both called_experts and onsite_experts of a State
    all s: State | no (s.called_experts & s.onsite_experts)

    // All current_alarms of a State are within the Conditions of the Qualifications of its experts
    all s: State |
        s.current_alarms in ((s.called_experts + s.onsite_experts).qualifications).conditions

    // Each called_expert is necessary for solving the State's current_alarms
    all s: State |
        all e: s.called_experts |
            some a: s.current_alarms |
                a not in (((s.called_experts - e) + s.onsite_experts).qualifications).conditions
}