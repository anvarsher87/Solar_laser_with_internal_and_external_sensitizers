%%%%%%%%%%%%%%%%%%   xalqagacha masofa Y %%%%%%%%%%%%%%%

function J=xalqagacha_masofa_Y(x0,y0,z0,xc,zc,cosx,cosy,cosz,a,b,c,d,r,R)

l=(-d-a*x0-b*y0-c*z0)/(a*cosx+b*cosy+c*cosz);

x1=x0+l*cosx;
y1=y0+l*cosy;
z1=z0+l*cosz;

if ((x1-xc)^2+(z1-zc)^2<=R^2 && (x1-xc)^2+(z1-zc)^2>=r^2)

    J=(y1-y0)/cosy;
else
    J=Inf;
end
end