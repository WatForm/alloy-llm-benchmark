abstract sig E {}  
abstract sig C {}  

sig C {  
    genls: set C  
}  

sig E {  
    isas: set C,  
    all_isas_attr: set C  
}  

fact DisjointSets {  
    E.disj C  
}  

fact GenlsStructure {  
    all c: C | one parent: C | parent in c.genls  
    lone root: C | root !in root.genls  
}  

fact IsasAttributes {  
    all e: E |  
        (e.all_isas_attr =  
         e.isas + (let reachable = {c: C | (c in e.isas) =>  
            some c.genls} | reachable))  
}  

fact NoSharedReachables {  
    all e: E |  
        no (e.isas.*genls & (e.isas - e.isas))  
}