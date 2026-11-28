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

fact {
    // Two different Qualifications cannot have exactly the same set of conditions
    all q1, q2: Qualification | q1 != q2 implies q1.conditions != q2.conditions

    // No Expert is in both a state's called_experts and onsite_experts
    all s: State | no (s.called_experts & s.onsite_experts)

    // State's current_alarms are within the conditions of the qualifications of either the onsite_experts or called_experts
    all s: State, c: Condition | c in s.current_alarms implies 
        some (e: Expert | e in s.onsite_experts and some (q: Qualification | q in e.qualifications and c in q.conditions)) or 
        some (e: Expert | e in s.called_experts and some (q: Qualification | q in e.qualifications and c in q.conditions))

    // No expert in a state's called_experts is unnecessary for solving that state's current_alarms
    all s: State, e: Expert | e in s.called_experts implies 
        (let rem_called = s.called_experts - e | 
            all c: s.current_alarms | 
                some (q: Qualification | q in s.onsite_experts.qualifications and c in q.conditions) or 
                some (q: Qualification | q in rem_called.qualifications and c in q.conditions))
}