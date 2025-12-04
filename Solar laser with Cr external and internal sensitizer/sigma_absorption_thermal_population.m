function [sigma_ab]=sigma_absorption_thermal_population (T)

% 2.7.2. Strongly Coupled Levels  by Zvelto

dE=[ 0 133 200 310 853 2002 2025 2110 2145 2461 2515 3922 3929 4032 4048 4236 4431 4495];
Z=0;
% T=300;
max=11;
kT=208.*T/300;
for i=1:max
Z=Z+exp(-dE(i)./kT);
end
% for i=1:max
%     f(i)=exp(-dE(i)./kT)/Z;
% end
fa=exp(-dE(8)./kT)./Z;
% fa=f(8);
% for j=1:5
% fa=fa+f(i);
% end
% fa;
% Nt=1.38e+20;  
sigma=2.8e-19;   %l=5;   % sigma ni tushunishim kerak; 
% N1=fa*Nt;
%  alfa_l=N1*sigma*l;
 
 sigma_ab=sigma*fa;
% alfa=N1*sigma;
return