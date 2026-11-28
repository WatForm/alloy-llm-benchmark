```alloy
sig Host {
    var id : downset {0..+}
}

sig Link {
    var id : downset {0..+}
    relation from : Link -> Host {
        this.id from host
    }
    relation to : Link -> Host {
        this.id to host
    }
}

inv disjoint {
    !x, y in Link where x.id = y.id
}

rule reverse {
    new : Link where new.id in Link
    old : Link where old.id in Link
    outgoing f from old -> Host {h}
    outgoing t from old -> Host {h}
    new.from := t.to
    new.to := f.from
    old.from := t.to
    old.to := f.from
}

rule reverse_exists {
    new : Link where new.id in Link
    outgoing from old -> Host {h}
    outgoing to old -> Host {h}
    new.from := h.id
    new.to := h.id
}
```