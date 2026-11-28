sig A {}  
sig B {}  
sig C {}  

// Relation r from A to B, and from B to C, enforcing total function from A to B and B to C
fact {  
    all a: A | one b: B | one c: C | r[a, b] and r[b, c]
}  

// Defining r as a total function
fun r: A -> B -> C {}