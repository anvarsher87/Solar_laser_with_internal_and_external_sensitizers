function alfa=prizma_burchagi(x,y,q,f)

n=1.491;  % bi o'rtacha sindrish ko'rsatkich

r=sqrt(x.^2+y.^2);

rp=q*ceil(r/q)-q/2;

gamma=asin((sin(atan(rp/f)))/n);

beta=atan(sin(gamma)/(n-cos(gamma)));

alfa=gamma+beta;