function aylantirgich_r_teta_z_dan_x_y_z_ga

global T radius_of_crystal Length_of_crystal T_x_y_z_a

r_max= radius_of_crystal;
ss=size(T);
teta = linspace(0, 2*pi, ss(2));
ro   = linspace(0,radius_of_crystal,ss(1));
l    = linspace(0,Length_of_crystal,ss(3));
ui=1;
% 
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

% figure
% scatter3(Z,Y,X, 10, S1A, 'filled','MarkerEdgeColor','None')


% 
% 
% figure

T_r_teta_z = T;  dem=size(T_r_teta_z);
% 
% r_max = 0.1443;
% Length_of_crystal=1.85;

x=linspace(-r_max,r_max,2*dem(1)); y=x;

%size(y)

r=linspace(0,r_max,dem(1));
t=linspace(0,360,dem(2));

z=linspace(0,Length_of_crystal,dem(3));

% real_r=x;



% for irr=1:length(real_r)
%
%     for iz=1:length(z)
%
%         ri=real_r(irr);
%
%         ind=floor(abs(ri/dr))+1;
%
%         T_R_z(irr,iz)= T_r_z(ind,iz)+273;
%
%     end
%
% end
%
% [RR,Z]=meshgrid(z,real_r);
%
% figure
% plot(real_r, T_R_z(:,1))

%surf(RR,Z,T_R_z)

for ix = 1:length(x)
    
    for iy=1:length(y)
        
        for iz=1:length(z)
            
            xc=x(ix); yc=y(iy);
            xd=x(ix); yd=y(iy);
            
            rc   = sqrt(xc^2+yc^2);
            
            %             tetac = atan2(yc,xc);
            if (xd>0)&&(yd>0)
                teta=180*atan(yd/xd)/pi;
            elseif (xd==0)&&(yd>0)
                teta=90;
            elseif (xd==0)&&(yd<0)
                teta=270;
            elseif (xd>0)&&(yd==0)
                teta=0;
            elseif (xd<0)&&(yd==0)
                teta=180;
            elseif (xd<0)&&(yd>0)
                teta=180+180*atan(yd/xd)/pi;
            elseif (xd<0)&&(yd<0)
                teta=180+180*atan(yd/xd)/pi;
            elseif (xd>0)&&(yd<0)
                teta=2*180+180*atan(yd/xd)/pi;
            elseif xd==0 && yd==0
                teta=0;
            else
                disp("Xatolik");
            end
            
            
            if rc <= r_max
                
                rr = abs(r-rc);
                
                teta_teta = abs( t - teta);
                
                [value1, in1]=min(rr);
                [value2, in2]=min(teta_teta);
                
%                 if rand>0.8
%                     asdad
%                 end
                
                T_x_y_z_a(ix,iy,iz) = T_r_teta_z(in1, in2, iz)+293;
                
            else
                T_x_y_z_a(ix,iy,iz) = 0;
            end
            
        end
        
    end
end


% 
%  E_xyz=T_x_y_z;
% ss0=size(E_xyz);
% clear X Y Z
% ram = 0.1443;
% L=Length_of_crystal;
% x_grid_number  = 50;        x_grid_size    = 2*ram/x_grid_number;
% z_grid_number  = 199;       z_d_grid_size  = L/z_grid_number;
% y_grid_number  = 50;        y_grid_size    = 2*ram/y_grid_number;
% 
% ui=1;
% 
% for ix=1:ss0(1)
%     
%     for iy=1:ss0(2)
%         
%         for iz=1:ss0(3)
%             
%             
%             if (((ix-1)*x_grid_size-ram)^2+((iy-1)*y_grid_size-ram)^2 <= ram^2)
%                 xc=(ix-1)*x_grid_size-ram;
%                 yc=(iy-1)*y_grid_size-ram;
%                 zc=(iz-1)*z_d_grid_size-0.5*L;
%                 
%                 %                 Rho  = hypot(xc,zc);
%                 %                 Teta = atan2(zc,xc); if Teta<0; Teta=Teta+2*pi; end
%                 %
%                 %                 %----------------------------------------------------------
%                 %                 rho_index = round(Rho/rho_grid_size)+1;
%                 %                 teta_index = round((Teta)/teta_grid_size)+1;
%                 %                 z_s_index = round((yc+0.5*L)/z_grid_size)+1;
%                 %                 E_slindr(rho_index,teta_index,z_s_index)=E_slindr(rho_index,teta_index,z_s_index)+1;
%                 %                 %----------------------------------------------------------
%                 
%                 
%                 X(ui)=xc;
%                 Y(ui)=yc;
%                 Z(ui)=zc;
%                 %                 S21A(ui)=mode_dist_x_y_z(ix,iy,iz);
%                 %                 S21A(ui)=u(ix,iy,iz);
%                 S21A(ui)=E_xyz(ix,iy,iz);
%                 %                 C=E_xyz(ix,iy,iz);
%                 %
%                 ui=ui+1;
%                 %                 if E_xyz(ix,iy,iz)>0 && rand>0.9999
%                 %                     %                     scatter3(xc,yc,zc)
%                 %                     C
%                 %                     scatter3(xc,yc,zc, 20, C, 'filled','MarkerEdgeColor','None')
%                 %                 end
%                 
%                 
%                 
%             end
%             
%             
%             
%         end
%     end
%     
% end
% 
% 
% 
% scatter3(Z,Y,X, 20, S21A)
% 
% 
% 
% 
% 
% 
% 
