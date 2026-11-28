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
    all s: Sensor | some s.raise_alarm_on
    all q: Qualification | some q.conditions
    all q1, q2: Qualification | q1 != q2 implies q1.conditions != q2.conditions
    all st: State | 
        all c: st.current_alarms | 
            c in (some e: st.onsite_experts | e.qualifications.conditions) or 
            c in (some e: st.called_experts | e.qualifications.conditions)
    all st: State | 
        no (st.called_experts & st.onsite_experts)
    all st: State, e: st.called_experts | 
        no (st.current_alarms - (e.qualifications.conditions))
}