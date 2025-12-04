clear all; clc; close all
%function aylantirgich_r_teta_z_dan_x_y_z_ga
load('distrub_CeNdYAG_Retro_ems325_10_04_2025.mat')


% global T radius_of_crystal Length_of_crystal T_x_y_z_a
% E_rtz=smooth3(E_rtz);
T=modeldan_olingan_yutlish_taqsimoti_11;
radius_of_crystal=0.25; Length_of_crystal=4; 
r_max= radius_of_crystal;
ss=size(T);
teta = linspace(0, 2*pi, ss(2));
ro   = linspace(0,radius_of_crystal,ss(1));
l    = linspace(0,Length_of_crystal,ss(3));
ui=1;
% 
clear X Y Z S1A

for ix=1:ss(1)
    
    for iy=1:ss(2)
        
        for iz=1:ss(3)
            
            X(ui)=ro(ix)*cos(teta(iy));
            Y(ui)=ro(ix)*sin(teta(iy));
            Z(ui)=l(iz);
            S1A(ui)=T(ix,iy,iz);
            ui=ui+1;
            
        end
    end
    
end
TE=T;
figure
scatter3(Z,Y,X, 10, S1A, 'filled','MarkerEdgeColor','None')
axis equal
zlim([0 0.25])

sum(sum(sum(TE)))
clear X Y Z
for ix=1:ss(1) % r 
    
    for iy=1:ss(2)
        
        for iz=1:ss(3)
            
           TY(ix,iy,iz) = TE(ix,iy,iz)/(2*ix-1); 
            
        end
    end
    
end
T1=T;
figure
for ix=1:ss(1)
    
    for iy=1:ss(2)
        
        for iz=1:ss(3)
            
            X(ui)=ro(ix)*cos(teta(iy));
            Y(ui)=ro(ix)*sin(teta(iy));
            Z(ui)=l(iz);
            S1A(ui)=1000*TY(ix,iy,iz);
            ui=ui+1;
            
        end
    end
    
end


scatter3(Z,Y,X, 10, S1A, 'filled','MarkerEdgeColor','None')
sum(sum(sum(TY)))
axis equal
zlim([0 0.25])
