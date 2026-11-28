sig A {}  
sig B {}  
sig C {}  

// Defining the relation r from A to (B -> C) as a total function
fun r: A -> B -> C {}  

// Fact enforcing that r is a total function from A to a relation from B to C
fact {  
    all a: A | one b: B | one c: C | r[a, b] = c 
}