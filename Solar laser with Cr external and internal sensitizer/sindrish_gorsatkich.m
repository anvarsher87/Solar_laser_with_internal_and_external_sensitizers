function n_lam=sindrish_gorsatkich(lam)
lam=lam/1000; % to'lqin uzunliq microda olinyotir
n_lam=1.478419+ 463182.1*10^(-8)./lam.^2 - 8.637338*10^(-6)./lam.^4;