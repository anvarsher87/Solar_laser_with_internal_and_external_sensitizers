%function [d] ni top berilgan x0, y0, xc, yc, R, cosx, cosy, fi, psi;
%silindrgacha masofani topish
function  J=cylindrgacha_masofa(x0, y0, z0, xc, yc, zc, r, cosx, cosy, cosz, h)


a=(cosx)^2+(cosz)^2;


b=2*(x0-xc)*cosx+2*(z0-zc)*cosz; 


c=(x0-xc)^2+(z0-zc)^2-r^2; 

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

y1=y0+d*cosy; 

if y1>yc && y1<yc+h
    J=d;
else
    J=Inf;
end

end



