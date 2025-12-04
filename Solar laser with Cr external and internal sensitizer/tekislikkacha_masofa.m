
%tekislikkacha masofani topish
function J=tekislikkacha_masofa(x0,y0,z0,cosx,cosy,cosz,a,b,c,d)

J=(-d-a*x0-b*y0-c*z0)/(a*cosx+b*cosy+c*cosz);
