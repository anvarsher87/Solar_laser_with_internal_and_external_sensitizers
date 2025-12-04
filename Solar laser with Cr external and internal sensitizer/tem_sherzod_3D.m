% this algoritim is being created by Anvar Sherniyozov to solvae heat
% equation in cylindrical kordinate systems

clear; clc; close all;


% load('distrub_NdYAG_Retro_22_08_2025_2.5sm1.5sm2sm.mat')
% load('distrub_CrNdYAG_Retro_22_08_2025_2.5sm1.5sm2sm.mat')
% load('distrub_NdYAG_Retro_22_08_2025_2.5sm1.5sm2sm_with_alexandrite.mat')
load('distrub_CeNdYAG_Retro_22_08_2025_2.5sm1.5sm2sm.mat')


% Q=E_rtz;
 
% Q=ones(size_of_pump);

Q=modeldan_olingan_yutlish_taqsimoti_11; 
size_of_pump = size(Q);

%-----------------defining constants---------------------------------------

%  O'zgartrish kk bo'lgan narsa
L  =  3.5;    % Length of the laser rod, in cm, I need to consider unitless
r  =  0.45; % Radius of the laser rod, in cm

 
b  =  2*pi; % Azmutal in radians

%  O'zgartrish kk bo'lgan narsa

nr =  size_of_pump(1);   % Number of nodes in the radial direction
nb =  size_of_pump(2);   % Number of nodes in the azumutal direction
nL =  size_of_pump(3);  % Number of nodes in L direction

K  =  0.129;         % Thermal conductivity Wcm^(-1)K^(-1)
ch =  0.59;         % Specefic heat J g-1 K-1
de =  4.56;         % Density g cm^(-3)
% H  =  1;            % The convective heat transfer coefﬁcient Wcm^(-2)K^(-1)
c  =  K/(ch*de);    % cm2 s-1;

ro =  linspace(0,r,nr);
l  =  linspace(0,L,nL);
%---------------------steps is space---------------------------------------
dz =  L/(nL-1);
dr =  r/(nr-1);
db =  b/(nb-1);
%--------------------- steps in time --------------------------------------
tmax = 10; nt   = 200001; dt   = tmax / (nt-1)
% uhiulj
%--------------------------------------------------------------------------
%------------------- checking stabelity condition--------------------------
if dt/dr^2 + dt/dz^2+dt/db^2 < 1/(2*c)
    
else
    h1 = dt/dr^2 + dt/db^2 + dt/dz^2;
    h2 = 1/(2*c);
    "Solution will be incorrect"
    hgfghg
end
%--------------------------------------------------------------------------
%--------------------- initilaization -------------------------------------
T     = zeros(nr,nb,nL)+293;         % in Kelvins
Tc    = 293;                         % Tempreture of coolant
%-----------------heat source distribution---------------------------------
%-------------------Loop over radial direction-------------------------

%  O'zgartrish kk bo'lgan narsa
Pump_power = 2200

Q0 = 0.1039*Pump_power;



%---------------------Normalization of source------------------------------

sum1=0;
for i=1:nr
    for   j=1:nb
        for k=1:nL
            if i==1
                sum1=sum1+Q(i,j,k)*db*(i*0.01)*dr^2*dz;  %Heat_distr(n,m)*2*pi*n*dr^2*dz*c*ro;
            else
                sum1=sum1+Q(i,j,k)*db*i*dr^2*dz;
            end
            
        end
    end
end

Heat_distr=Q/sum1; Q = Q0*Heat_distr;
% --------------------------------------------------------------------------
figure             % To see the pumping distribution

S2p=Q;

ss=size(Q);

teta = linspace(0, 2*pi, nb);

ui=1;

clear X Y Z

for ix=1:ss(1)
    
    for iy=1:ss(2)
        
        for iz=1:ss(3)
            
            X(ui)=ro(ix)*cos(teta(iy));
            Y(ui)=ro(ix)*sin(teta(iy));
            Z(ui)=l(iz);
            S31A(ui)=S2p(ix,iy,iz);
            ui=ui+1;
            
        end
    end
    
end

scatter3(Z,Y,X, 20, S31A, 'filled','MarkerEdgeColor','None')
xlabel('x'); ylabel('y'); zlabel('z');colormap jet; axis equal; ylim([0 r])

%--------------------------Paramters of animation--------------------------
figure; 
rasm_tartibi=1; step_of_time=5000; 
obj=VideoWriter('animation.avi');
obj.Quality = 100; obj.FrameRate = 4; open(obj)
%-----------------------Loop over time steps-------------------------------
% h=linspace(0.2,1,nL); 

h=0.5;
tic
t = 0;
for m=1:nt
    
    t=t+dt;
    
    if rand>0.9999
        m
        pause(0.01)  % prevents to overheating of computing machine
    end
    %-------------------Loop over radial direction-------------------------
    for i=1:nr
        
        %------------------Loop over azumuatal direction-------------------
        
        for j=1:nb
            
            %--------------Loop over axial direction-----------------------
            for k=1:nL
%                 H = h(k);
                H=h;
                IM = (Q(i,j,k))/K;
                
                if k==1
                    
                    if i==1
                        
                        if j==1
                            T(i,j,k) = T(i,j,k) + dt*c*                    ( ...
                                (1/(0.01*dr))*(T(i+1,j,k)-T(i,j,k))/dr      + ...
                                (1/(0.01*dr))*(T(i+1,j,k)-T(i,j,k))/dr      + ...
                                (-T(i,j,k)+T(i,j,k+1))/dz^2                + ...
                                ((H*(Tc-T(i,j,k))/K))/dz                   + ...
                                IM                                         );
                        elseif j==nb
                            T(i,j,k) = T(i,j,k) + dt*c*                         ( ...
                                (1/(0.1*dr))*(T(i+1,j,k)-T(i,j,k))/dr                + ...
                                (1/(0.1*dr))*(T(i+1,j,k)-T(i,j,k))/dr                + ...
                                (-T(i,j,k)+T(i,j,k+1))/dz^2         + ...
                                ((H*(Tc-T(i,j,k))/K))/dz            + ...
                                IM                                          );
                        else
                            T(i,j,k) = T(i,j,k) + dt*c*                         ( ...
                                (1/(0.1*dr))*(T(i+1,j,k)-T(i,j,k))/dr                + ...
                                (1/(0.1*dr))*(T(i+1,j,k)-T(i,j,k))/dr                + ...
                                (-T(i,j,k)+T(i,j,k+1))/dz^2         + ...
                                ((H*(Tc-T(i,j,k))/K))/dz            + ...
                                IM                                         );
                        end
                        
                    elseif i == nr
                        
                        if j==1
                            T(i,j,k) = T(i,j,k) + dt*c*                         ( ...
                                (T(i-1,j,k)-T(i,j,k))/dr^2         + ...
                                ((H*(Tc-T(i,j,k))/K))/dr           + ...
                                (1/ro(i))*(H*(Tc-T(i,j,k))/K)                + ...
                                (1/ro(i)^2)*(T(i,nb,k)-2*T(i,j,k)+T(i,j+1,k))/db^2 + ...
                                (-T(i,j,k)+T(i,j,k+1))/dz^2         + ...
                                ((H*(Tc-T(i,j,k))/K))/dz            + ...
                                IM                                          );
                        elseif j==nb
                            T(i,j,k) = T(i,j,k) + dt*c*                         ( ...
                                (T(i-1,j,k)-T(i,j,k))/dr^2         + ...
                                ((H*(Tc-T(i,j,k))/K))/dr           + ...
                                (1/ro(i))*(H*(Tc-T(i,j,k))/K)                + ...
                                (1/ro(i)^2)*(T(i,j-1,k)-2*T(i,j,k)+T(i,1,k))/db^2 + ...
                                (-T(i,j,k)+T(i,j,k+1))/dz^2         + ...
                                ((H*(Tc-T(i,j,k))/K))/dz            + ...
                                IM                                          );
                        else
                            T(i,j,k) = T(i,j,k) + dt*c*                         ( ...
                                (T(i-1,j,k)-T(i,j,k))/dr^2         + ...
                                ((H*(Tc-T(i,j,k))/K))/dr           + ...
                                (1/ro(i))*(H*(Tc-T(i,j,k))/K)                + ...
                                (1/ro(i)^2)*(T(i,j-1,k)-2*T(i,j,k)+T(i,j+1,k))/db^2 + ...
                                (-T(i,j,k)+T(i,j,k+1))/dz^2         + ...
                                ((H*(Tc-T(i,j,k))/K))/dz            + ...
                                IM                                          );
                        end
                        
                        
                    else
                        if j==1
                            T(i,j,k) = T(i,j,k) + dt*c*                         ( ...
                                (T(i-1,j,k)-2*T(i,j,k)+T(i+1,j,k))/dr^2         + ...
                                (1/ro(i))*(T(i+1,j,k)-T(i,j,k))/dr                + ...
                                (1/ro(i)^2)*(T(i,nb,k)-2*T(i,j,k)+T(i,j+1,k))/db^2 + ...
                                (-T(i,j,k)+T(i,j,k+1))/dz^2         + ...
                                ((H*(Tc-T(i,j,k))/K))/dz            + ...
                                IM                                          );
                        elseif j==nb
                            T(i,j,k) = T(i,j,k) + dt*c*                         ( ...
                                (T(i-1,j,k)-2*T(i,j,k)+T(i+1,j,k))/dr^2         + ...
                                (1/ro(i))*(T(i+1,j,k)-T(i,j,k))/dr                + ...
                                (1/ro(i)^2)*(T(i,j-1,k)-2*T(i,j,k)+T(i,1,k))/db^2 + ...
                                (-T(i,j,k)+T(i,j,k+1))/dz^2         + ...
                                ((H*(Tc-T(i,j,k))/K))/dz            + ...
                                IM                                          );
                        else
                            T(i,j,k) = T(i,j,k) + dt*c*                         ( ...
                                (T(i-1,j,k)-2*T(i,j,k)+T(i+1,j,k))/dr^2         + ...
                                (1/ro(i))*(T(i+1,j,k)-T(i,j,k))/dr                + ...
                                (1/ro(i)^2)*(T(i,j-1,k)-2*T(i,j,k)+T(i,j+1,k))/db^2 + ...
                                (-T(i,j,k)+T(i,j,k+1))/dz^2         + ...
                                ((H*(Tc-T(i,j,k))/K))/dz            + ...
                                IM                                          );
                        end
                        
                        
                    end
                    %------------------------------------------------------
                    
                    
                elseif k==nL
                    %---------------------boundary coundition in z---------
                    if i==1
                        
                        if j==1
                            T(i,j,k) = T(i,j,k) + dt*c*                         ( ...
                                (1/(0.1*dr))*(T(i+1,j,k)-T(i,j,k))/dr                + ...
                                (1/(0.1*dr))*(T(i+1,j,k)-T(i,j,k))/dr                + ...
                                (T(i,j,k-1)-T(i,j,k))/dz^2         + ...
                                ((H*(Tc-T(i,j,k))/K))/dz           + ...
                                IM                                          );
                        elseif j==nb
                            T(i,j,k) = T(i,j,k) + dt*c*                         ( ...
                                (1/(0.1*dr))*(T(i+1,j,k)-T(i,j,k))/dr                + ...
                                (1/(0.1*dr))*(T(i+1,j,k)-T(i,j,k))/dr                + ...
                                (T(i,j,k-1)-T(i,j,k))/dz^2         + ...
                                ((H*(Tc-T(i,j,k))/K))/dz           + ...
                                IM                                          );
                        else
                            T(i,j,k) = T(i,j,k) + dt*c*                         ( ...
                                (1/(0.1*dr))*(T(i+1,j,k)-T(i,j,k))/dr                + ...
                                (1/(0.1*dr))*(T(i+1,j,k)-T(i,j,k))/dr                + ...
                                (T(i,j,k-1)-T(i,j,k))/dz^2         + ...
                                ((H*(Tc-T(i,j,k))/K))/dz           + ...
                                IM                                          );
                        end
                        
                    elseif i == nr
                        
                        if j==1
                            T(i,j,k) = T(i,j,k) + dt*c*                         ( ...
                                (T(i-1,j,k)-T(i,j,k))/dr^2         + ...
                                ((H*(Tc-T(i,j,k))/K))/dr           + ...
                                (1/ro(i))*(H*(Tc-T(i,j,k))/K)                + ...
                                (1/ro(i)^2)*(T(i,nb,k)-2*T(i,j,k)+T(i,j+1,k))/db^2 + ...
                                (T(i,j,k-1)-T(i,j,k))/dz^2         + ...
                                ((H*(Tc-T(i,j,k))/K))/dz           + ...
                                IM                                          );
                        elseif j==nb
                            T(i,j,k) = T(i,j,k) + dt*c*                         ( ...
                                (T(i-1,j,k)-T(i,j,k))/dr^2         + ...
                                ((H*(Tc-T(i,j,k))/K))/dr           + ...
                                (1/ro(i))*(H*(Tc-T(i,j,k))/K)                + ...
                                (1/ro(i)^2)*(T(i,j-1,k)-2*T(i,j,k)+T(i,1,k))/db^2 + ...
                                (T(i,j,k-1)-T(i,j,k))/dz^2         + ...
                                ((H*(Tc-T(i,j,k))/K))/dz           + ...
                                IM                                          );
                        else
                            T(i,j,k) = T(i,j,k) + dt*c*                         ( ...
                                (T(i-1,j,k)-T(i,j,k))/dr^2         + ...
                                ((H*(Tc-T(i,j,k))/K))/dr           + ...
                                (1/ro(i))*(H*(Tc-T(i,j,k))/K)                + ...
                                (1/ro(i)^2)*(T(i,j-1,k)-2*T(i,j,k)+T(i,j+1,k))/db^2 + ...
                                (T(i,j,k-1)-T(i,j,k))/dz^2         + ...
                                ((H*(Tc-T(i,j,k))/K))/dz           + ...
                                IM                                          );
                        end
                        
                        
                    else
                        if j==1
                            T(i,j,k) = T(i,j,k) + dt*c*                         ( ...
                                (T(i-1,j,k)-2*T(i,j,k)+T(i+1,j,k))/dr^2         + ...
                                (1/ro(i))*(T(i+1,j,k)-T(i,j,k))/dr                + ...
                                (1/ro(i)^2)*(T(i,nb,k)-2*T(i,j,k)+T(i,j+1,k))/db^2 + ...
                                (T(i,j,k-1)-T(i,j,k))/dz^2         + ...
                                ((H*(Tc-T(i,j,k))/K))/dz           + ...
                                IM                                          );
                        elseif j==nb
                            T(i,j,k) = T(i,j,k) + dt*c*                         ( ...
                                (T(i-1,j,k)-2*T(i,j,k)+T(i+1,j,k))/dr^2         + ...
                                (1/ro(i))*(T(i+1,j,k)-T(i,j,k))/dr                + ...
                                (1/ro(i)^2)*(T(i,j-1,k)-2*T(i,j,k)+T(i,1,k))/db^2 + ...
                                (T(i,j,k-1)-T(i,j,k))/dz^2         + ...
                                ((H*(Tc-T(i,j,k))/K))/dz           + ...
                                IM                                          );
                        else
                            T(i,j,k) = T(i,j,k) + dt*c*                         ( ...
                                (T(i-1,j,k)-2*T(i,j,k)+T(i+1,j,k))/dr^2         + ...
                                (1/ro(i))*(T(i+1,j,k)-T(i,j,k))/dr                + ...
                                (1/ro(i)^2)*(T(i,j-1,k)-2*T(i,j,k)+T(i,j+1,k))/db^2 + ...
                                (T(i,j,k-1)-T(i,j,k))/dz^2         + ...
                                ((H*(Tc-T(i,j,k))/K))/dz           + ...
                                IM                                          );
                        end
                        
                        
                    end
                    %------------------------------------------------------
                    
                else
                    if i==1
                        
                        if j==1
                            T(i,j,k) = T(i,j,k) + dt*c*                         ( ...
                                (1/(0.1*dr))*(T(i+1,j,k)-T(i,j,k))/dr                + ...
                                (1/(0.1*dr))*(T(i+1,j,k)-T(i,j,k))/dr                + ...
                                (T(i,j,k-1)-2*T(i,j,k)+T(i,j,k+1))/dz^2         + ...
                                IM                                          );
                        elseif j==nb
                            T(i,j,k) = T(i,j,k) + dt*c*                         ( ...
                                (1/(0.1*dr))*(T(i+1,j,k)-T(i,j,k))/dr                + ...
                                (1/(0.1*dr))*(T(i+1,j,k)-T(i,j,k))/dr                + ...
                                (T(i,j,k-1)-2*T(i,j,k)+T(i,j,k+1))/dz^2         + ...
                                IM                                          );
                        else
                            T(i,j,k) = T(i,j,k) + dt*c*                         ( ...
                                (1/(0.1*dr))*(T(i+1,j,k)-T(i,j,k))/dr                + ...
                                (1/(0.1*dr))*(T(i+1,j,k)-T(i,j,k))/dr                + ...
                                (T(i,j,k-1)-2*T(i,j,k)+T(i,j,k+1))/dz^2         + ...
                                IM                                          );
                        end
                        
                    elseif i == nr
                        
                        if j==1
                            T(i,j,k) = T(i,j,k) + dt*c*                         ( ...
                                (T(i-1,j,k)-T(i,j,k))/dr^2         + ...
                                ((H*(Tc-T(i,j,k))/K))/dr           + ...
                                (1/ro(i))*(H*(Tc-T(i,j,k))/K)                + ...
                                (1/ro(i)^2)*(T(i,nb,k)-2*T(i,j,k)+T(i,j+1,k))/db^2 + ...
                                (T(i,j,k-1)-2*T(i,j,k)+T(i,j,k+1))/dz^2         + ...
                                IM                                          );
                        elseif j==nb
                            T(i,j,k) = T(i,j,k) + dt*c*                         ( ...
                                (T(i-1,j,k)-T(i,j,k))/dr^2         + ...
                                ((H*(Tc-T(i,j,k))/K))/dr           + ...
                                (1/ro(i))*(H*(Tc-T(i,j,k))/K)                + ...
                                (1/ro(i)^2)*(T(i,j-1,k)-2*T(i,j,k)+T(i,1,k))/db^2 + ...
                                (T(i,j,k-1)-2*T(i,j,k)+T(i,j,k+1))/dz^2         + ...
                                IM                                          );
                        else
                            T(i,j,k) = T(i,j,k) + dt*c*                         ( ...
                                (T(i-1,j,k)-T(i,j,k))/dr^2         + ...
                                ((H*(Tc-T(i,j,k))/K))/dr           + ...
                                (1/ro(i))*(H*(Tc-T(i,j,k))/K)                + ...
                                (1/ro(i)^2)*(T(i,j-1,k)-2*T(i,j,k)+T(i,j+1,k))/db^2 + ...
                                (T(i,j,k-1)-2*T(i,j,k)+T(i,j,k+1))/dz^2         + ...
                                IM                                          );
                        end
                        
                        
                    else
                        if j==1
                            T(i,j,k) = T(i,j,k) + dt*c*                         ( ...
                                (T(i-1,j,k)-2*T(i,j,k)+T(i+1,j,k))/dr^2         + ...
                                (1/ro(i))*(T(i+1,j,k)-T(i,j,k))/dr                + ...
                                (1/ro(i)^2)*(T(i,nb,k)-2*T(i,j,k)+T(i,j+1,k))/db^2 + ...
                                (T(i,j,k-1)-2*T(i,j,k)+T(i,j,k+1))/dz^2         + ...
                                IM                                          );
                        elseif j==nb
                            T(i,j,k) = T(i,j,k) + dt*c*                         ( ...
                                (T(i-1,j,k)-2*T(i,j,k)+T(i+1,j,k))/dr^2         + ...
                                (1/ro(i))*(T(i+1,j,k)-T(i,j,k))/dr                + ...
                                (1/ro(i)^2)*(T(i,j-1,k)-2*T(i,j,k)+T(i,1,k))/db^2 + ...
                                (T(i,j,k-1)-2*T(i,j,k)+T(i,j,k+1))/dz^2         + ...
                                IM                                          );
                        else
                            T(i,j,k) = T(i,j,k) + dt*c*                         ( ...
                                (T(i-1,j,k)-2*T(i,j,k)+T(i+1,j,k))/dr^2         + ...
                                (1/ro(i))*(T(i+1,j,k)-T(i,j,k))/dr                + ...
                                (1/ro(i)^2)*(T(i,j-1,k)-2*T(i,j,k)+T(i,j+1,k))/db^2 + ...
                                (T(i,j,k-1)-2*T(i,j,k)+T(i,j,k+1))/dz^2         + ...
                                IM                                          );
                        end
                        
                        
                    end
                    
                end
                
            end
            %--------------------------------------------------------------
            
        end
        %------------------------------------------------------------------
        
    end
%         %--------------------------vaqt bo'yicha chizish-----------------------
    if m == step_of_time*rasm_tartibi
        
       
            
        rasm_tartibi=rasm_tartibi+1;
        
       m
        ss=size(T); teta = linspace(0, 2*pi, nb); ui=1;
        
        clear X Y Z
        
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
%         scatter3(Z,Y,X, 10, S1A, 'filled','MarkerEdgeColor','None');
        hold off
        
        xlabel('x'); ylabel('y'); zlabel('z');
        axis equal; axis off; zlim([-0.25 0]); view(-60,30); colormap jet; colorbar; 
        Max_value_of_T=round(max(max(max(T))));
        Min_value_of_T=round(min(min(min(T))));
        t=round(10000*t)/10000;
        title("Time = " + t + " sec"+";"+ " Max: " + Max_value_of_T+ " K"+ " , " + " Min: " + Min_value_of_T + " K" )
        ax.TitleHorizontalAlignment = 'left';
        f = getframe(gcf);
        writeVideo(obj,f);
        pause(0.1)
%         delete(rasm)
        
    end
    
    
    Tmax(m) = max(max(max(T)));
    %----------------------------------------------------------------------
end
toc

   plot(Tmax)
% 123123
% dsfdsdf
figure
ss=size(T); teta = linspace(0, 2*pi, nb); ui=1;
T=T-293;
clear X Y Z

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



scatter3(Z,Y,X, 10, S1A, 'filled','MarkerEdgeColor','None')

xlabel('x'); ylabel('y'); zlabel('z');
axis equal

Pump_power
% 13 mins 
% colorbar('Direction','reverse')