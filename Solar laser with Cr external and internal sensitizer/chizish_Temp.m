
clear; clc; close all;

% subplot(2,2,1);
% load('Temperature_CrNdYAG_Retro_14_06_2025_2.5sm1.3sm500mln.mat')
% load('Temperature_NdYAG_Retro_14_06_2025_2.5sm1.3sm500mln.mat')
% load('Temperature_NdYAG_Retro_50ems_14_06_2025_2.5sm1.3sm500mln.mat')
% load('Temperature_NdYAG_Retro_325ems_14_06_2025_2.5sm1.3sm500mln.mat')

% load('TTemperature_NdYAG_Retro_14_06_2025_2.5sm1.3sm500mln.mat')
% load('TTemperature_NdYAG_Retro_50ems_14_06_2025_2.5sm1.3sm500mln.mat')
% load('TTemperature_NdYAG_Retro_325ems_14_06_2025_2.5sm1.3sm500mln.mat')
% load('TTemperature_CrNdYAG_Retro_14_06_2025_2.5sm1.3sm500mln_1000.mat')
% load('TEMP_NdYAG_Retro_12_07_2025_2.5sm1.5sm_3000.mat')
% load('Ctemp_CrNdYAG_Retro_22_08_2025_2.5sm1.5sm2sm_3000.mat')
load('BTemp_CeNdYAG_Retro_22_08_2025_2.5sm1.5sm2sm_3000.mat')

% T=modeldan_olingan_yutlish_taqsimoti_11;
r=0.45;
L=3.5;
ss=size(T);
nr=ss(1);
nb=ss(2);
nL=ss(3);
teta = linspace(0, 2*pi, nb); ui=1;
ro =  linspace(0,r,nr);
l = linspace(0,L,nL);
        
        clear X Y Z
        
        for ix=1:ss(1)
            
            for iy=1:ss(2)
                
                for iz=1:ss(3)
                    
                    X(ui)=ro(ix)*cos(teta(iy));
                    Y(ui)=ro(ix)*sin(teta(iy));
                    Z(ui)=l(iz);
                    S1A(ui)=T(ix,iy,iz)+293;
                    ui=ui+1;
                    
                end
            end
            
        end
        scatter3(Z,-Y,X, 10, S1A, 'filled','MarkerEdgeColor','None');
        hold off
        
        xlabel('x'); ylabel('y'); zlabel('z');
        axis equal; 
        axis off; 
        zlim([-0.45 0]); view(-66,25);
        
%         caxis([100 400])
        colormap jet;
        colorbar; 
        Max_value_of_T=round(max(max(max(T))))+293;
        Min_value_of_T=round(min(min(min(T))))+293;
        
%         title(" Temperature :Nd:YAG  " + " "+":"+ " Max: " + Max_value_of_T+ " K"+ " , " + " Min: " + Min_value_of_T + " K" )
title(" Nd:YAG " + " "+":"+ " Max: " + Max_value_of_T+ " K"+ "                     " )

%     Tmax(m) = max(max(max(T)));

% colorbar('Direction','reverse')
hold on
hhghghh
subplot(2,2,2);
% load('TTemperature_NdYAG_Retro_14_06_2025_2.5sm1.3sm500mln.mat')
load('TTemperature_NdYAG_Retro_50ems_14_06_2025_2.5sm1.3sm500mln.mat')
% load('TTemperature_NdYAG_Retro_325ems_14_06_2025_2.5sm1.3sm500mln.mat')
% load('TTemperature_CrNdYAG_Retro_14_06_2025_2.5sm1.3sm500mln_1000.mat')

% T=modeldan_olingan_yutlish_taqsimoti_11;
r=0.25;
L=3.5;
ss=size(T);
nr=ss(1);
nb=ss(2);
nL=ss(3);
teta = linspace(0, 2*pi, nb); ui=1;
ro =  linspace(0,r,nr);
l = linspace(0,L,nL);
        
        clear X Y Z
        
        for ix=1:ss(1)
            
            for iy=1:ss(2)
                
                for iz=1:ss(3)
                    
                    X(ui)=ro(ix)*cos(teta(iy));
                    Y(ui)=ro(ix)*sin(teta(iy));
                    Z(ui)=l(iz);
                    S1A(ui)=T(ix,iy,iz)+293;
                    ui=ui+1;
                    
                end
            end
            
        end
        scatter3(Z,-Y,X, 10, S1A, 'filled','MarkerEdgeColor','None');
        hold off
        
        xlabel('x'); ylabel('y'); zlabel('z');
        axis equal; 
        axis off; 
        zlim([-0.25 0]); view(-66,25); colormap jet; 
%         caxis([100 400])
        colorbar; 
        Max_value_of_T=round(max(max(max(T))))+293;
        Min_value_of_T=round(min(min(min(T))))+293;
        
%         title(" Temperature Nd:YAG  " + " "+"+ alexandrite (50 C) "+":"+ " Max: " + Max_value_of_T+ " K"+ " , " + " Min: " + Min_value_of_T + " K" )
title("Nd:YAG"+" "+"+alexandrite(50 C)" + " "+":"+ "Max:" + Max_value_of_T+ " K"+ "  " )

    
%     Tmax(m) = max(max(max(T)));

% colorbar('Direction','reverse')
hold on

subplot(2,2,3);
% load('TTemperature_NdYAG_Retro_14_06_2025_2.5sm1.3sm500mln.mat')
% load('TTemperature_NdYAG_Retro_50ems_14_06_2025_2.5sm1.3sm500mln.mat')
load('TTemperature_NdYAG_Retro_325ems_14_06_2025_2.5sm1.3sm500mln.mat')
% load('TTemperature_CrNdYAG_Retro_14_06_2025_2.5sm1.3sm500mln_1000.mat')

% T=modeldan_olingan_yutlish_taqsimoti_11;
r=0.25;
L=3.5;
ss=size(T);
nr=ss(1);
nb=ss(2);
nL=ss(3);
teta = linspace(0, 2*pi, nb); ui=1;
ro =  linspace(0,r,nr);
l = linspace(0,L,nL);
        
        clear X Y Z
        
        for ix=1:ss(1)
            
            for iy=1:ss(2)
                
                for iz=1:ss(3)
                    
                    X(ui)=ro(ix)*cos(teta(iy));
                    Y(ui)=ro(ix)*sin(teta(iy));
                    Z(ui)=l(iz);
                    S1A(ui)=T(ix,iy,iz)+293;
                    ui=ui+1;
                    
                end
            end
            
        end
        scatter3(Z,-Y,X, 10, S1A, 'filled','MarkerEdgeColor','None');
        hold off
        
        xlabel('x'); ylabel('y'); zlabel('z');
        axis equal; 
        axis off; 
        zlim([-0.25 0]); view(-66,25); colormap jet; 
%         caxis([100 400])
        colorbar; 
        Max_value_of_T=round(max(max(max(T))))+293;
        Min_value_of_T=round(min(min(min(T))))+293;
%         title(" Temperature Nd:YAG  " + " "+"+ alexandrite (325 C) "+":"+ " Max: " + Max_value_of_T+ " K"+ " , " + " Min: " + Min_value_of_T + " K" )
title("               Nd:YAG"+" "+"+alexandrite(325 C)" + " "+":"+ "Max:" + Max_value_of_T+ " K"+ "  " )

%     Tmax(m) = max(max(max(T)));

% colorbar('Direction','reverse')
hold on

subplot(2,2,4);
% load('TTemperature_NdYAG_Retro_14_06_2025_2.5sm1.3sm500mln.mat')
% load('TTemperature_NdYAG_Retro_50ems_14_06_2025_2.5sm1.3sm500mln.mat')
% load('TTemperature_NdYAG_Retro_325ems_14_06_2025_2.5sm1.3sm500mln.mat')
load('TTemperature_CrNdYAG_Retro_14_06_2025_2.5sm1.3sm500mln_1000.mat')

% T=modeldan_olingan_yutlish_taqsimoti_11;
r=0.25;
L=3.5;
ss=size(T);
nr=ss(1);
nb=ss(2);
nL=ss(3);
teta = linspace(0, 2*pi, nb); ui=1;
ro =  linspace(0,r,nr);
l = linspace(0,L,nL);
        
        clear X Y Z
        
        for ix=1:ss(1)
            
            for iy=1:ss(2)
                
                for iz=1:ss(3)
                    
                    X(ui)=ro(ix)*cos(teta(iy));
                    Y(ui)=ro(ix)*sin(teta(iy));
                    Z(ui)=l(iz);
                    S1A(ui)=T(ix,iy,iz)+293;
                    ui=ui+1;
                    
                end
            end
            
        end
        scatter3(Z,-Y,X, 10, S1A, 'filled','MarkerEdgeColor','None');
        hold off
        
        xlabel('x'); ylabel('y'); zlabel('z');
        axis equal; 
        axis off; 
        zlim([-0.25 0]); view(-66,25); colormap jet;
%         caxis([100 400])
        colorbar; 
        Max_value_of_T=round(max(max(max(T))))+293;
        Min_value_of_T=round(min(min(min(T))))+293;
        t=1;
%         title(" Temperature Cr:Nd:YAG  " + " "+":"+ " Max: " + Max_value_of_T+ " K"+ " , " + " Min: " + Min_value_of_T + " K" )
title("             Cr:Nd:YAG " + " "+":"+ " Max: " + Max_value_of_T+ " K"+ "  " )

%     Tmax(m) = max(max(max(T)));

% colorbar('Direction','reverse')


