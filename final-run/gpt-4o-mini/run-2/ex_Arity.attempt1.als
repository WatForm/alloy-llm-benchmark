sig A {}  
sig B {}  
sig C {}  

fact {  
    A in B.r.C  
    all a: A | one r.a  
}  

fun r: A -> B -> C {}