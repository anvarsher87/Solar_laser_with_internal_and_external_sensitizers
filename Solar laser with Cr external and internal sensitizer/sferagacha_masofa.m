%%%%%%%%%%%%%%  sferagacha masofa   %%%%%%%%%%%%%%%%%%%%%%

function  J=sferagacha_masofa(x0, y0, z0, xc, yc, zc, r, cosx, cosy, cosz)


a=(cosx)^2+(cosy)^2+(cosz)^2;


b=2*(x0-xc)*cosx+2*(y0-yc)*cosy++2*(z0-zc)*cosz; 


c=(x0-xc)^2+(y0-yc)^2+(z0-zc)^2-r^2; 

D=b^2-4*a*c; 

if D<0
    J=inf;
else
    
    d(1)=(-b-sqrt(D))/(2*a);
    
    if d(1)<0
        d(1)=Inf;
    end
    
    d(2)=(-b+sqrt(D))/(2*a);
    if d(2)<0
        d(2)=Inf;
    end
    
    if d(1)<1e-9; d(1)=0; end; if d(2)<1e-9; d(2)=0; end;
    d;
    if d(1)>0 && d(2)>0
        
        J=min(d);        
    
    else
        J=max(d);
    end
end
end
    