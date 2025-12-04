%%%%%%%%%%%%%%%%%%   xalqagacha masofa Z  %%%%%%%%%%%%%%%

function J=xalqagacha_masofa(x0,y0,z0,cosx,cosy,cosz,a,b,c,d,r,R)

l=(-d-a*x0-b*y0-c*z0)/(a*cosx+b*cosy+c*cosz);

x1=x0+l*cosx;
y1=y0+l*cosy;
z1=z0+l*cosz;

if (x1^2+y1^2<=R^2 && x1^2+y1^2>=r^2)

    J=(z1-z0)/cosz;
else
    J=Inf;
end
end