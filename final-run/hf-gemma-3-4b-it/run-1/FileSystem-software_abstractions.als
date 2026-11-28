```alloy
sig Object {}
sig Directory {
    contents : set Object
}

sig File {
    contents : set Object
}

sig Alias {
    contents : set Object
}

rel contents {
    dir : Directory,
    obj : Object
}

rel to {
    alias : Alias,
    obj : Object
}

const Root : Directory where Root != Object
```