%konusgacha masofani topish
function  J=konusgacha_masofa_1(x0, y0, z0, xc, yc, zc, h, cosx, cosy, cosz,r,R)


a=(cosx)^2+(cosy)^2-h*(cosz)^2;


b=2*(x0-xc)*cosx+2*(y0-yc)*cosy-2*h*(z0-zc)*cosz;


c=(x0-xc)^2+(y0-yc)^2-h*(z0-zc)^2;

D=b^2-4*a*c;


if D<0
    J=Inf;
else
    
    d(1)=(-b+sqrt(D))/(2*a);
    d(2)=(-b-sqrt(D))/(2*a);
    
    if d(1) < 1e-9; d(1)=Inf;  end; if d(2) < 1e-9;  d(2)=Inf;    end
    
    x1=x0+d(1)*cosx;
    y1=y0+d(1)*cosy;
    z1=z0+d(1)*cosz;
    if (x1^2+y1^2<=R^2 && x1^2+y1^2>=r^2 && z1>zc)
        d(1)=d(1);
    else
        d(1)=Inf;
    end
    
    x1=x0+d(2)*cosx;
    y1=y0+d(2)*cosy;
    z1=z0+d(2)*cosz;
    if (x1^2+y1^2<=R^2 && x1^2+y1^2>=r^2 && z1>zc)
        d(2)=d(2);
    else
        d(2)=Inf;
    end
    
    
    
    if d(1)>0 && d(2)>0
        
        J=min(d);
    elseif d(1)==Inf && d(2)==Inf
        
        J=Inf;
    else
        
        J=min(d);
    end
end
J;

end