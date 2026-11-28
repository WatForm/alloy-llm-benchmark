sig Condition {}
sig Sensor { raise_alarm_on: Condition }
sig Qualification { conditions: some Condition }
sig Expert { qualifications: some Qualification }
sig State {
    called_experts: Expert,
    onsite_experts: Expert,
    current_alarms: Condition
}

fact unique_qualification_conditions {
    no q1, q2: Qualification | q1 != q2 && q1.conditions = q2.conditions
}

fact solve_all_alarms {
    all s: State | s.current_alarms in s.onsite_experts.qualifications.conditions + s.called_experts.qualifications.conditions
}

fact no_expert_overlap {
    all s: State | no s.called_experts & s.onsite_experts
}

fact no_unnecessary_called_expert {
    all s: State, e: s.called_experts | not s.current_alarms in s.onsite_experts.qualifications.conditions + (s.called_experts - e).qualifications.conditions
}