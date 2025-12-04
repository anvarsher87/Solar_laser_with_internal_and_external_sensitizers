%function [d] ni top berilgan x0, y0, xc, yc, R, cosx, cosy, fi, psi;
%silindrgacha masofani topish
function  J=cylindrgacha_masofa(x0, y0, z0, xc, yc, zc, r, cosx, cosy, cosz, h)


a=(cosx)^2+(cosy)^2;


b=2*x0*cosx+2*y0*cosy;


c=x0^2+y0^2-r^2;

D=b^2-4*a*c;

if D<0
    J=inf;
else
    
    d(1)=(-b-sqrt(D))/(2*a);
    d(2)=(-b+sqrt(D))/(2*a);
    
    if d(1)<1e-9; d(1)=Inf; end; if d(2)<1e-9; d(2)=Inf; end
    
    z1=z0+d(1)*cosz;
    
    if z1>zc && z1<zc+h
        d(1)=d(1);
    else
        d(1)=Inf;
    end
    d(1);
    z1=z0+d(2)*cosz;
    
    if z1>zc && z1<zc+h
        d(2)=d(2);
    else
        d(2)=Inf;
    end
    d(2);    
    
    if d(1)>0 && d(2)>0
        
        J=min(d);
    elseif d(1)==Inf && d(2)==Inf
        
        J=Inf;
    else
        
        J=min(d);
    end
end


end



