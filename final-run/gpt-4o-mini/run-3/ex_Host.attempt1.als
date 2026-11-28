sig Host {}  

sig Link {  
    from: Host,  
    to: Host  
}  

fact {  
    all l: Link |  
        l.from in Host and  
        l.to in Host and  
        no (l' : Link |  
            l'.from = l.to and  
            l'.to = l.from)  
}  

fact {  
    all l: Link |  
        Link = Link + Link {from = l.to, to = l.from}  
}  

fact {  
    all l: Link |  
        l in Link implies  
        Link = Link + Link {from = l.to, to = l.from}  
}