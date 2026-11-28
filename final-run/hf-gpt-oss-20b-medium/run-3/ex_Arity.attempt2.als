sig A {}
sig B {}
sig C {}

r: A -> B -> C

fact total {
    all a: A | one b: B, c: C | (a, b, c) in r
}