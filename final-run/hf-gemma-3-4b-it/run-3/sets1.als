```alloy
sig Set {}
sig Element {}

key elements: Set @ elements -> Element

pred disjoint {
  s: Set, e: Element ->
  all e' : Element | e' in s => e' = e
}
```