sig Color {}  
one sig Red extends Color {}  
one sig Yellow extends Color {}  
one sig Green extends Color {}  

sig Light {}  

sig LightState {  
    color: Color  
}  

sig Junction {  
    lights: set Light  
}  

fact {  
    all ls: LightState, j: Junction |  
        #((j.lights).color - Red) <= 1  
}