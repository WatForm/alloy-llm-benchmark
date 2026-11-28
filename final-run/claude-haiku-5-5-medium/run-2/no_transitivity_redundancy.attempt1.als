```alloy
sig N {
  suivant: set N
}

fact acyclicOverN {
  no n: N | n in n.^suivant
}

fact acyclic {
  no n: N | n in n.^suivant
}

fact noShortcutAndLongPath {
  no n, m: N | m in n.suivant and m in n.^suivant.^suivant
}
```