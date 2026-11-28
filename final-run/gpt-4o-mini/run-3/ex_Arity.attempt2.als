signature A {}  
signature B {}  
signature C {}  

fact {  
    A !== B  
    A !== C  
    B !== C  
}  

sig r extends A -> B -> C {}  

fact {  
    total(r)  
}