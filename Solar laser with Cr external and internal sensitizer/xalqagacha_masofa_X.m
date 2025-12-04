%%%%%%%%%%%%%%%%%%   xalqagacha masofa X %%%%%%%%%%%%%%%

function J=xalqagacha_masofa_X(x0,y0,z0,yc,zc,cosx,cosy,cosz,a,b,c,d,r,R)

l=(-d-a*x0-b*y0-c*z0)/(a*cosx+b*cosy+c*cosz);

x1=x0+l*cosx;
y1=y0+l*cosy;
z1=z0+l*cosz;

if ((y1-yc)^2+(z1-zc)^2<=R^2 && (y1-yc)^2+(z1-zc)^2>=r^2)

    J=(x1-x0)/cosx;
else
    J=Inf;
end
end