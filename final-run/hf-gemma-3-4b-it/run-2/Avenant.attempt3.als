```alloy
signature Amendment, Modification, ModifiedEntity, Date

relation modifications {from Amendment to Modification}
relation modified_entity {from Modification to ModifiedEntity}
relation application_date {from Modification to Date}

attribute exactly_one_Amendment : Amendment {
    select a in Amendment
    exists m in modifications(a)
    then exists me in modified_entity(m)
    and exists d in application_date(m)
}

property exactly_one_Amendment
```