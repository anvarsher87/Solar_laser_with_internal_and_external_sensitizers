%function [d] ni top berilgan x0, y0, xc, yc, R, cosx, cosy, fi, psi;
%silindrgacha masofani topish
function  J=cylindrgacha_masofa(x0, y0, z0, xc, yc, zc, r, cosx, cosy, cosz, h)


a=(cosz)^2+(cosy)^2;


b=2*(z0-zc)*cosz+2*(y0-yc)*cosy; 


c=(z0-zc)^2+(y0-yc)^2-r^2;  

D=b^2-4*a*c; 

if D<0
    d=inf;
else
    
    d(1)=(-b-sqrt(D))/(2*a);
    d(2)=(-b+sqrt(D))/(2*a);
    
    if d(1)<1e-9; d(1)=0; end; if d(2)<1e-9; d(2)=0; end
    
    if d(1)>0 && d(2)>0
        d=min(d);
    elseif d(1)<=0 && d(2)<=0
        d=Inf;
    else
        d=max(d);
      
    end
end

x1=x0+d*cosx; 

if x1>xc && x1<xc+h
    J=d;
else
    J=Inf;
end

end



