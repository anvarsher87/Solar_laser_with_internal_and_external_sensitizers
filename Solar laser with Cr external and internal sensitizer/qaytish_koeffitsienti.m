
function qaytishning_ortachasi=qaytish_koeffitsienti(yonalish,n1,n2,normal)

alfa = abs(acos((dot(yonalish,normal))));

if alfa>pi/2; alfa=pi-alfa; end 

beta = asin(n1*sin(alfa)/n2);

if beta>pi/2; beta=pi-beta; end

qaytishning_ortachasi=0.5*((sin(alfa-beta)/sin(alfa+beta))^2+(tan(alfa-beta)/tan(alfa+beta))^2);