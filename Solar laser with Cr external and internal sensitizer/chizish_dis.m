

clear all; clc;  close all;

% subplot(2,2,1);
load('distrub_CrNdYAG_Retro_22_08_2025_2.5sm1.5sm2sm.mat')
% load('distrub_NdYAG_Retro_22_08_2025_2.5sm1.5sm2sm.mat')
% load('distrub_NdYAG_Retro_22_08_2025_2.5sm1.5sm2sm_with_alexandrite.mat')
% load('distrub_CeNdYAG_Retro_22_08_2025_2.5sm1.5sm2sm.mat')
ram=0.45; L=3.5;

T=modeldan_olingan_yutlish_taqsimoti_1;
sum(sum(sum(T)))/500000000
%-----------------------------------
% figure
ss0=size(T);
x_grid_number  = ss0(1);        x_grid_size    = 2*ram/x_grid_number;
y_grid_number  = ss0(2);        y_grid_size    = 2*ram/y_grid_number;
z_grid_number  = ss0(3);       z_grid_size  = L/z_grid_number;

% P_x(x_index)=sum(sum(E_xyz(x_index,:,:)));
% P_y(z_index)=sum(sum(E_xyz(:,z_index,:)));
% P_z(y_index)=sum(sum(E_xyz(:,:,y_index)));

clear X Y Z
ui=1;

for ix=1:ss0(1)
    
    for iy=1:ss0(2)
        
        for iz=1:ss0(3)
            
            
            if (((ix-1)*x_grid_size-ram)^2+((iy-1)*y_grid_size-ram)^2 <= ram^2)
                xc=(ix-1)*x_grid_size-ram;
                yc=(iy-1)*y_grid_size-ram;
                zc=(iz-1)*z_grid_size-0.5*L;
                
                if xc<0
                    break
                end                
                
                X(ui)=xc;
                Y(ui)=yc;
                Z(ui)=zc;
                S21A(ui)=T(ix,iy,iz);
                
                ui=ui+1;
            end
        end
    end
    
end

scatter3(Z,-Y,-X, 20, S21A, 'filled','MarkerEdgeColor','none')
Max_value_of_T=round(max(max(max(T))))
Min_value_of_T=round(min(min(min(T))));
colormap jet; colorbar;
hold on
title(" Nd:YAG " + " "+" " )
% title(" Distribution : Nd:YAG  " + " "+"+ alexandrite (325 C)    Max:" + Max_value_of_T+ " " )

xlabel('x'); ylabel('y'); zlabel('z');

axis equal
% xlim([-2.6 1.7])
% ylim([0 0.25])
axis off
view(-66,25)

grid on
ffddff
subplot(2,2,2);
% load('distrub_NdYAG_Retro_14_06_2025_2.5sm1.3sm500mln.mat')
load('distrub_NdYAG_Retro_50ems_14_06_2025_2.5sm1.3sm500mln.mat')
% load('distrub_NdYAG_Retro_325ems_14_06_2025_2.5sm1.3sm500mln.mat')
% load('distrub_CrNdYAG_Retro_14_06_2025_2.5sm1.3sm500mln.mat')

ram=0.25; L=3.5;

T=modeldan_olingan_yutlish_taqsimoti_1;
%-----------------------------------
% figure
ss0=size(T);
x_grid_number  = ss0(1);        x_grid_size    = 2*ram/x_grid_number;
y_grid_number  = ss0(2);        y_grid_size    = 2*ram/y_grid_number;
z_grid_number  = ss0(3);       z_grid_size  = L/z_grid_number;

% P_x(x_index)=sum(sum(E_xyz(x_index,:,:)));
% P_y(z_index)=sum(sum(E_xyz(:,z_index,:)));
% P_z(y_index)=sum(sum(E_xyz(:,:,y_index)));

clear X Y Z
ui=1;

for ix=1:ss0(1)
    
    for iy=1:ss0(2)
        
        for iz=1:ss0(3)
            
            
            if (((ix-1)*x_grid_size-ram)^2+((iy-1)*y_grid_size-ram)^2 <= ram^2)
                xc=(ix-1)*x_grid_size-ram;
                yc=(iy-1)*y_grid_size-ram;
                zc=(iz-1)*z_grid_size-0.5*L;
                
                if xc<0
                    break
                end                
                
                X(ui)=xc;
                Y(ui)=yc;
                Z(ui)=zc;
                S21A(ui)=T(ix,iy,iz);
                
                ui=ui+1;
            end
        end
    end
    
end

scatter3(Z,-Y,-X, 20, S21A, 'filled','MarkerEdgeColor','none')
Max_value_of_T=round(max(max(max(T))))
Min_value_of_T=round(min(min(min(T))));
colormap jet; colorbar;
hold on
title(" Nd:YAG  " + " "+"+ alexandrite (50 C)        " + " "+" " )
% title(" Distribution : Nd:YAG  " + " "+"+ alexandrite (325 C)    Max:" + Max_value_of_T+ " " )

xlabel('x'); ylabel('y'); zlabel('z');

axis equal
% xlim([-2.6 1.7])
% ylim([0 0.25])
axis off
view(-66,25)

grid on

subplot(2,2,3);
% load('distrub_NdYAG_Retro_14_06_2025_2.5sm1.3sm500mln.mat')
% load('distrub_NdYAG_Retro_50ems_14_06_2025_2.5sm1.3sm500mln.mat')
load('distrub_NdYAG_Retro_325ems_14_06_2025_2.5sm1.3sm500mln.mat')
% load('distrub_CrNdYAG_Retro_14_06_2025_2.5sm1.3sm500mln.mat')

ram=0.25; L=3.5;

T=modeldan_olingan_yutlish_taqsimoti_1;
%-----------------------------------
% figure
ss0=size(T);
x_grid_number  = ss0(1);        x_grid_size    = 2*ram/x_grid_number;
y_grid_number  = ss0(2);        y_grid_size    = 2*ram/y_grid_number;
z_grid_number  = ss0(3);       z_grid_size  = L/z_grid_number;

% P_x(x_index)=sum(sum(E_xyz(x_index,:,:)));
% P_y(z_index)=sum(sum(E_xyz(:,z_index,:)));
% P_z(y_index)=sum(sum(E_xyz(:,:,y_index)));

clear X Y Z
ui=1;

for ix=1:ss0(1)
    
    for iy=1:ss0(2)
        
        for iz=1:ss0(3)
            
            
            if (((ix-1)*x_grid_size-ram)^2+((iy-1)*y_grid_size-ram)^2 <= ram^2)
                xc=(ix-1)*x_grid_size-ram;
                yc=(iy-1)*y_grid_size-ram;
                zc=(iz-1)*z_grid_size-0.5*L;
                
                if xc<0
                    break
                end                
                
                X(ui)=xc;
                Y(ui)=yc;
                Z(ui)=zc;
                S21A(ui)=T(ix,iy,iz);
                
                ui=ui+1;
            end
        end
    end
    
end

scatter3(Z,-Y,-X, 20, S21A, 'filled','MarkerEdgeColor','none')
Max_value_of_T=round(max(max(max(T))))
Min_value_of_T=round(min(min(min(T))));
colormap jet; colorbar;
hold on
title("        Nd:YAG  " + " "+"+ alexandrite (325 C) " + " "+" " )
% title(" Distribution : Nd:YAG  " + " "+"+ alexandrite (325 C)    Max:" + Max_value_of_T+ " " )

xlabel('x'); ylabel('y'); zlabel('z');

axis equal
% xlim([-2.6 1.7])
% ylim([0 0.25])
axis off
view(-66,25)

grid on

subplot(2,2,4);
% load('distrub_NdYAG_Retro_14_06_2025_2.5sm1.3sm500mln.mat')
% load('distrub_NdYAG_Retro_50ems_14_06_2025_2.5sm1.3sm500mln.mat')
% load('distrub_NdYAG_Retro_325ems_14_06_2025_2.5sm1.3sm500mln.mat')
load('distrub_CrNdYAG_Retro_14_06_2025_2.5sm1.3sm500mln.mat')

ram=0.25; L=3.5;

T=modeldan_olingan_yutlish_taqsimoti_1;
%-----------------------------------
% figure
ss0=size(T);
x_grid_number  = ss0(1);        x_grid_size    = 2*ram/x_grid_number;
y_grid_number  = ss0(2);        y_grid_size    = 2*ram/y_grid_number;
z_grid_number  = ss0(3);       z_grid_size  = L/z_grid_number;

% P_x(x_index)=sum(sum(E_xyz(x_index,:,:)));
% P_y(z_index)=sum(sum(E_xyz(:,z_index,:)));
% P_z(y_index)=sum(sum(E_xyz(:,:,y_index)));

clear X Y Z
ui=1;

for ix=1:ss0(1)
    
    for iy=1:ss0(2)
        
        for iz=1:ss0(3)
            
            
            if (((ix-1)*x_grid_size-ram)^2+((iy-1)*y_grid_size-ram)^2 <= ram^2)
                xc=(ix-1)*x_grid_size-ram;
                yc=(iy-1)*y_grid_size-ram;
                zc=(iz-1)*z_grid_size-0.5*L;
                
                if xc<0
                    break
                end                
                
                X(ui)=xc;
                Y(ui)=yc;
                Z(ui)=zc;
                S21A(ui)=T(ix,iy,iz);
                
                ui=ui+1;
            end
        end
    end
    
end

scatter3(Z,-Y,-X, 20, S21A, 'filled','MarkerEdgeColor','none')
Max_value_of_T=round(max(max(max(T))))
Min_value_of_T=round(min(min(min(T))));
colormap jet; colorbar;
hold on
title(" Cr:Nd:YAG " + " "+" " )
% title(" Distribution : Nd:YAG  " + " "+"+ alexandrite (325 C)    Max:" + Max_value_of_T+ " " )

xlabel('x'); ylabel('y'); zlabel('z');

axis equal
% xlim([-2.6 1.7])
% ylim([0 0.25])
axis off
view(-66,25)

grid on



