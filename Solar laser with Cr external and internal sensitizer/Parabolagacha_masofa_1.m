%%%%%%%%%%%%%% Parabolagacha masofani topish %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
function  J = Parabolagacha_masofa_1(x0, y0, z0, xc, yc, zc, k, cosx, cosy, cosz,r,R)


a=(cosx)^2+(cosy)^2;


b=2*(x0-xc)*cosx+2*(y0-yc)*cosy+k*cosz; 


c=(x0-xc)^2+(y0-yc)^2+k*(z0-zc); 

D=b^2-4*a*c; 


if D<0
    m=Inf;
else
    
    m11=(-b+sqrt(D))/(2*a);
    if m11 < 1e-9
        m11=Inf;
    end
x1=x0+m11*cosx;
y1=y0+m11*cosy;
z1=z0+m11*cosz; 
if (x1^2+y1^2<=R^2 && x1^2+y1^2>=r^2)   
    m1=m11;
else
    m1=Inf;
end
    
    m22=(-b-sqrt(D))/(2*a);
    
    if m22 < 1e-9
        m22=Inf;
    end
x1=x0+m22*cosx;
y1=y0+m22*cosy;
z1=z0+m22*cosz; 
if (x1^2+y1^2<=R^2 && x1^2+y1^2>=r^2)   
    m2=m22;
else
    m2=Inf;
end    
    m0=[m1 m2];
    
    m=min(m0);
    %---ozgarish
    
% z1=z0+m*cosz;
%     if z1>zc
%         
%         m=max(m0);
%         
%     end
%     %----
end

J=m;

end