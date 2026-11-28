```alloy
sig Object {
    -- No fields
}

sig Directory {
    -- No fields
}

sig File {
    -- No fields
}

sig Alias {
    -- No fields
}

rel contents {
    dir : Directory,
    obj : Object
}

rel to {
    alias : Alias,
    obj : Object
}

const Root : Directory where Root != Root
```