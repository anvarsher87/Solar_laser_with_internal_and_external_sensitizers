
clear all; clc; close all;

% %%%%%%%%%%%%%%%%%%  Parabola    %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
R0=352; f=R0/4; R00=100; R01=10;
set(gcf,'DefaultSurfaceEdgeColor',[0.5 0.50 0.50])
E0=zeros(500,500);

t=R01^2:1:R00^2;
F=sqrt(1*t);
zcp=0;
[X,Y,Z] = cylinder(F,50);
parabola=zeros(4,4); parabola(1,1)=1; parabola(2,2)=1; parabola(3,3)=0; parabola(3,4)=-R0/2; parabola(4,3)=-R0/2; parabola(4,4)=-R0*zcp;
% surf(+R01^2/R0+Z*(R00^2-R01^2)/R0,Y,X, 'EdgeColor', 'None', 'FaceColor','b','FaceAlpha', '0.3')
% ((f-R00^2/(4*f))^2+R00^2);
FF = (((f-R00^2/(4*f))^2+R00^2)*2*0.0046)/f
RF=0.75;
hold on
% %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%  Frenel lens   %%%%%%%%%%%%%%%%%%%%%%%%%%
% focal_length=88;  % in sm, bi parketer kuxatilgan va Fresneli sotib olgan joydaki barilgan parketir
% f=focal_length;
% Frenel_diametri=100;   % in sm, Fresnel lensing diametiri
% Frenel_linza_asosining_qalinliqi=0.3; aq=Frenel_linza_asosining_qalinliqi; % Frenel lens 2 qisimdan iborat: birinchisi dishlari va dishla durgan asos: shu asosing qalinliqi 3 mm akan
% FD=Frenel_diametri;  % Fresnel linxaning diametri
%
% R0=FD/2; % Fresnel linzaning radiusi
% n=3500;  % bo'lishlar soni, Fresnel lensing yorisinda nicha dish borliqi
% q=R0/n; % har bir bo'lak(dish) qalinliqining uxunliqi
% %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%


% ichidagi walls
ik_tamoniX_T=2.2;  ik_tamoniY_T=4.2;  ik_tamoniZ_T=3;
ik_tamoniX=1.5;  ik_tamoniY=2.5;  ik_tamoniZ=2; 
sensetizer_X=1.5; sensetizer_Y=2.5; sensetizer_Z=0.3;

sensetizer_bor=1;
retro=1;

fc=f;  focus_surish=0;
Rm=0.45;
rs=0.60;
Rs=0.70;

hk=3.5; 

hh=0.2;
nx=1;     %havo sindirish ko'Ratkichi
nk=1.45;  %old kvaR sindirish ko'Ratkichi
ns=1.33;  %suv sindirish ko'Ratkichi
nr=1.8;   %kristall sindirish ko'Ratkichi


%muhitni sal orqaroq qoyish garak;
% aktive muhit
center_lasing_medium_slinder=fc+Rs+hh;
[xs, ys, zs]=cylinder(Rm,50);
surf(center_lasing_medium_slinder+xs,hk*zs-hk/2,ys,'EdgeColor', 'None', 'FaceColor', 'm', 'FaceAlpha', '0.3')


[xs, ys, zs]=cylinder(Rs,50);
surf(center_lasing_medium_slinder+xs,hk*zs-hk/2,ys,'EdgeColor', 'None', 'FaceColor', 'b', 'FaceAlpha', '0.1')

[xs, ys, zs]=cylinder(rs,50);
surf(center_lasing_medium_slinder+xs,hk*zs-hk/2,ys,'EdgeColor', 'None', 'FaceColor', 'b', 'FaceAlpha', '0.1')


% ichidagi walls
end_of_pump_cavity=fc+ik_tamoniZ;
xx=linspace(fc, end_of_pump_cavity, 50); yy=linspace(-ik_tamoniY/2,ik_tamoniY/2,50);
[x, y] = meshgrid(xx,yy); % Generate x and y data
z = zeros(size(x, 1)); % Generate z data
surf(x, y, z+ik_tamoniX/2,'EdgeColor', 'None', 'FaceColor', 'k', 'FaceAlpha', '0.1') % Plot the surface
surf(x, y, z-ik_tamoniX/2,'EdgeColor', 'None', 'FaceColor', 'k', 'FaceAlpha', '0.1') % Plot the surface


xx=linspace(fc,end_of_pump_cavity,50); yy=linspace(-ik_tamoniX/2,ik_tamoniX/2,50);
[x, y] = meshgrid(xx,yy); % Generate x and y data
z = zeros(size(x, 1)); % Generate z data
surf(x, z+ik_tamoniY/2, y, 'EdgeColor', 'None', 'FaceColor', 'k', 'FaceAlpha', '0.1') % Plot the surface
surf(x, z-ik_tamoniY/2, y,'EdgeColor', 'None', 'FaceColor', 'k', 'FaceAlpha', '0.1') % Plot the surface


xx=linspace(-ik_tamoniY/2,ik_tamoniY/2,50); yy=linspace(-ik_tamoniX/2,ik_tamoniX/2,50);
[x, y] = meshgrid(xx,yy); % Generate x and y data
z = zeros(size(x, 1)); % Generate z data
surf(z+fc, x, y, 'EdgeColor', 'None', 'FaceColor', 'k', 'FaceAlpha', '0.1') % Plot the surface
surf(z+end_of_pump_cavity, x, y,'EdgeColor', 'None', 'FaceColor', 'k', 'FaceAlpha', '0.1') % Plot the surface


if sensetizer_bor==1
    % ichidagi walls
    xx=linspace(-sensetizer_Y/2,sensetizer_Y/2,50); yy=linspace(-sensetizer_X/2,sensetizer_X/2,50);
    [x, y] = meshgrid(xx,yy); % Generate x and y data
    z = zeros(size(x, 1)); % Generate z data
    surf(z+end_of_pump_cavity-0.001, x, y, 'EdgeColor', 'None', 'FaceColor', 'g', 'FaceAlpha', '0.2') % Plot the surface
    surf(z+end_of_pump_cavity-sensetizer_Z, x, y,'EdgeColor', 'None', 'FaceColor', 'g' , 'FaceAlpha', '0.2') % Plot the surface
    
    end_of_pump_cavity=fc+ik_tamoniZ;
    xx=linspace(end_of_pump_cavity, end_of_pump_cavity-sensetizer_Z, 50); yy=linspace(-sensetizer_Y/2,sensetizer_Y/2,50);
    [x, y] = meshgrid(xx,yy); % Generate x and y data
    z = zeros(size(x, 1)); % Generate z data
    surf(x, y, z+sensetizer_X/2,'EdgeColor', 'None', 'FaceColor', 'g', 'FaceAlpha', '0.5') % Plot the surface
    surf(x, y, z-sensetizer_X/2,'EdgeColor', 'None', 'FaceColor', 'g', 'FaceAlpha', '0.5') % Plot the surface
    
    xx=linspace(end_of_pump_cavity, end_of_pump_cavity-sensetizer_Z,50); yy=linspace(-sensetizer_X/2,sensetizer_X/2,50);
    [x, y] = meshgrid(xx,yy); % Generate x and y data
    z = zeros(size(x, 1)); % Generate z data
    surf(x, z+sensetizer_Y/2, y, 'EdgeColor', 'None', 'FaceColor', 'g', 'FaceAlpha', '0.5') % Plot the surface
    surf(x, z-sensetizer_Y/2, y,'EdgeColor', 'None', 'FaceColor', 'g', 'FaceAlpha', '0.5') % Plot the surface
end

% % % % % oldidagi kvartz
% [xs, ys, zs]=cylinder(1/2*ik_tamoniY,50); surf(fc+hk+2*hk-hk/4*zs,ys,xs,'EdgeColor', 'None', 'FaceColor', 'k', 'FaceAlpha', '0.25')
[ro, bur]=meshgrid(0:0.01:RF, 0:0.01*pi:2*pi); xoy=ro.*sin(bur); yoy=ro.*cos(bur); zoy=zeros(size(xoy))+fc-0.001;
surf(zoy,yoy,xoy, 'EdgeColor', 'None', 'FaceColor', 'k','FaceAlpha', '0.003')
% surf(zoy-hk/4,yoy,xoy, 'EdgeColor', 'None', 'FaceColor', 'k','FaceAlpha', '0.15')
%------------------------------------------
[ro, bur]=meshgrid(Rm:0.01:Rs, 0:0.01*pi:2*pi); xoy=ro.*sin(bur); yoy=ro.*cos(bur); zoy=zeros(size(xoy));
surf(yoy+center_lasing_medium_slinder,zoy+hk/2,xoy, 'EdgeColor', 'None', 'FaceColor', 'b','FaceAlpha', '0.1')
surf(yoy+center_lasing_medium_slinder,zoy-hk/2,xoy, 'EdgeColor', 'None', 'FaceColor', 'b','FaceAlpha', '0.1')

[ro, bur]=meshgrid(0:0.01:Rm, 0:0.01*pi:2*pi); xoy=ro.*sin(bur); yoy=ro.*cos(bur); zoy=zeros(size(xoy));
surf(yoy+center_lasing_medium_slinder,zoy+hk/2,xoy, 'EdgeColor', 'None', 'FaceColor', 'y','FaceAlpha', '0.5')
surf(yoy+center_lasing_medium_slinder,zoy-hk/2,xoy, 'EdgeColor', 'None', 'FaceColor', 'y','FaceAlpha', '0.5')


hold on;

%%%%%%%%%%%%%%% Taqsimot %%%%%%%%%%%%%%%%%%

x_grid_number  = 49;        x_grid_size    = 2*Rm/x_grid_number;
z_grid_number  = 49;        z_grid_size    = 2*Rm/z_grid_number;
y_grid_number  = 199;       y_grid_size  = hk/y_grid_number;

E_xyz = zeros(x_grid_number+1,z_grid_number+1,y_grid_number+1);

x_grid_size_F=2*RF/x_grid_number;

E_xz = zeros(x_grid_number+1,z_grid_number+1);
E_yz = zeros(y_grid_number+1,z_grid_number+1);
E_xy = zeros(x_grid_number+1,y_grid_number+1);
% E_xz_F = zeros(x_grid_number+1,z_grid_number+1);

E_x = zeros(x_grid_number+1);
E_y = zeros(y_grid_number+1);
E_z = zeros(z_grid_number+1);
P_x=0; P_y=0; P_z=0;

%%%%%%%%%%%%%%% Temperature Taqsimoti %%%%%%%%%%%%%%%%%%
r_grid_number = 24;               r_grid_size = Rm/r_grid_number;
teta_grid_number= 71;             teta_grid_size = 2*pi/teta_grid_number;
y_grid_number  = 199;              y_d_grid_size  = (hk)/y_grid_number;

E_rtz = zeros(r_grid_number+1,teta_grid_number+1,y_grid_number+1);

xlabel('x')
ylabel('y')
zlabel('z')
%--------------------------------------------


% %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
hold on
% A=dlmread('sunspec2500.txt'); % quyoshing spektiri
A=dlmread('sunspec4000_NREL.txt'); % quyoshing spektiri

% B=dlmread('Nd_YAG_abs.txt'); % yordamichi malumot, lazer qristalining yutish
B= dlmread('Ce_Nd_YAG_abs.txt');
% B= dlmread('Cr_Nd_YAG_abs.txt');
C= dlmread('alexandr_abs.txt');
% C= dlmread('TiSapphire_abs.txt');
% M= dlmread('Alexandrite_50_em.txt');
M= dlmread('Alexandrite_325_em.txt');

% M= dlmread('TiSapphire emission.txt');
load('otkazish.mat');

% figure()
% i=300:1000;     %2500;2499;
% plot(i,B(i)); grid on;
% hold on;
% 
% % figure(3)
% i=300:1000;     %2500;2499;
% plot(i,C(i),'r'); grid on;
% hold on;
% figure(2)
% 
% for i=1:1000;
%     M1(i)=(M(i+1)-M(i))/(0.1*i);
% end;
% i=300:1000;  %2499;
% plot(i,60000*M1(i),'m');
% pause(1)
% hold on;
% 
% % for i=1:1000;
% %     N1(i)=(N(i+1)-N(i))/(0.1*i);
% % end;
% % i=300:1000;  %2499;
% % plot(i,25000*N1(i),'k');
% % pause(1)
% % hold on;
% 
% 
% for i=1:1000;
%     A1(i)=(A(i+1)-A(i))/(0.01*i);
% end;
% i=300:1000;  %2499;
% plot(i,60000*A1(i),'g');
% pause(1)
% grid on
% hold on;

% figure()
% %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% axis equal;
grid on
sigma=0.8;  solid_angle=pi/2;
QE = 0.9;
h_plank=6.62e-34;
c=3e+8;
wavelength=1064;
Qaytarish_coef=0.94;
qaytarish_parabola=0.9;
E_T=0; E_Power=0; eabsorbed_to_heat=0; E_Power_m=0; new_m_E=0;

yutilganlar=0;  yutilganlar_m=0;  cavity_ga_kirdi=0; lost_at_wall=0;
water_way_loss=0; cavitydan_qaytish=0; crystall_way_loss=0; cvars_way_loss=0; lost_at_Sensitizer=0;



 counter_4=0; counter_5=0; 
Average_wavelength=0;  Average_E=0;
tic




chizish=1;
jami_fotonlar=1
N=zeros(1, 2500);
for k=1:jami_fotonlar
    
    if rand>0.9999; disp(k); end  % bi xator loop nera galganini go'rsatadi
    
    % fotoning to'lqin uxunliqini aniqlash
    tasodifiy_son=rand;
    for i=1:4000
        if tasodifiy_son<=A(i)
            ftu=i;  % ftu - fotoning to'lqin uxunliqi daganini bildiradi
            break;
        end
    end
    ftu;
    E_T=E_T+1/ftu;
    Average_E=Average_E+1/ftu;
    Average_wavelength=Average_wavelength+ftu;
    old_ftu=ftu;
    
    %----------------------------absorption-----------------------------------
    abs_coef=B(ftu); abs_length=absorption_length(abs_coef);
    %     if abs_length>1900;  zaya_1_angsat_yutilmidi=zaya_1_angsat_yutilmidi+1; continue; end
    %------------------------------------------------------------------------
    abs_length;
    
    abs_coef_m=C(ftu); abs_length_m=absorption_length(abs_coef_m);
    abs_length_m;
    %         if rand>otkazishi(ftu-199,2)/100
    %             Konsentratorda_yoqotish=Konsentratorda_yoqotish+1;
    %             continue;
    %         end
    %             % Fotoning Frenel linzasina tushgandaki dastlabki kordinatasi tasodifiy topiladi
    %             burchak=rand*2*pi; % tasodifiy burchak
    %             random_r=R0*sqrt(rand); % tasodifiy radius
    %             r_i(1)=random_r*cos(burchak);
    %             r_i(2)=random_r*sin(burchak);
    %             r_i(3)=(q*ceil(sqrt(r_i(1)^2+r_i(2)^2)/q)-sqrt(r_i(1)^2+r_i(2)^2))*tan(prizma_burchagi(r_i(1),r_i(2),q,f));
    %             r_i(3)=r_i(3).*(-1);
    %             % Fotoning dastlabki yo'nalishi tasodifiy topiladi
    %             gamma=rand*0.0046;
    %             % semi-angular diameter of the Sun(ray), 0.0046 radians
    %             alfa=sqrt(rand)*2*pi; % 56 bet Fourier optics by Goodman
    %             cos_z_f=cos(gamma); cos_x_f=sin(gamma)*cos(alfa); cos_y_f=sin(gamma)*sin(alfa);
    %             cos_f=[cos_x_f,cos_y_f,cos_z_f];
    %
    %             r0=-100; % shunchaki tanlangan
    %
    %             r_f(1)=r_i(1)+r0*cos_x_f; r_f(2)=r_i(2)+r0*cos_y_f; r_f(3)=r_i(3)+r0*cos_z_f;
    %
    %             %     plot3([r_i(3),r_f(3)],[r_i(2),r_f(2)],[r_i(1),r_f(1)],'Color','r','LineWidth',1);
    %
    %             alfa=-prizma_burchagi(r_i(1),r_i(2),q,f);
    %             %   % foton tushgan sirting normalini aniqlash
    %             cos_z_s=cos(alfa);
    %             cos_y_s=sin(alfa)*sin(burchak);
    %             cos_x_s=sin(alfa)*cos(burchak);
    %             cos_s=[cos_x_s,cos_y_s,cos_z_s];
    %             %r0=-15;
    %
    %             n_frenel=sindrish_gorsatkich(ftu); % barilgan to'lqin uzunlikdagi sindrish go'rsatgich
    %             % n_frenel=1.491;
    %
    %             r_i=r_f;
    %
    %             if rand>qaytish_sinish_ehtimolliqi(cos_f,cos_s,nx,n_frenel)
    %                 [~,yonalish]=cheg_cos(cos_f,cos_s,nx,n_frenel);
    %             else
    %                 Konsentratorda_yoqotish=Konsentratorda_yoqotish+1;
    %                 continue;
    %             end
    %
    %             r_f(3)=aq;
    %             r0=(r_f(3)-r_i(3))/cos_z_f;
    %             r_f(1)=r_i(1)+r0*cos_x_f; r_f(2)=r_i(2)+r0*cos_y_f;
    %             %     plot3([r_i(3),r_f(3)],[r_i(2),r_f(2)],[r_i(1),r_f(1)],'Color','b','LineWidth',1);
    %
    %             past_normali=[0 0 1];
    %             [~,yonalish]=cheg_cos(yonalish,past_normali,n_frenel,nx);
    %             r_i=r_f;
    
    %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%  Parabola %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
    if rand>qaytarish_parabola
        
        continue;
    end
    
    Rp=sqrt(rand(1))*(R00-R01)+R01;   %Rp parabolaga tegishli
    
    fi=rand(1)*2*pi;
    r_i(1)=Rp*cos(fi);
    r_i(2)=Rp*sin(fi);
    r_i(3)=(r_i(1)^2+r_i(2)^2)/R0;
    
    psi=acos(rand(1))*0.0046*1/2;
    teta=rand(1)*2*pi;
    yonalish(1)=sin(psi)*cos(teta);
    yonalish(2)=sin(psi)*sin(teta);
    yonalish(3)=cos(psi);
    yonalish=-yonalish;
    norm(yonalish);
    kordinata=r_i; yuza_tur=parabola; n=-normalni_top(kordinata, yuza_tur);
    
    yonalish=yonalish-2*n*dot(yonalish,n);
    
    %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
    
    r_f(3)=fc-focus_surish;
    r0=(r_f(3)-r_i(3))/yonalish(3);
    r_f=r_i+r0*yonalish;
    %         if chizish==1;  plot3([r_i(3),r_f(3)],[r_i(2),r_f(2)],[r_i(1),r_f(1)],'Color','b', 'LineWidth',1);   end
    
    if r_f(1)^2+r_f(2)^2 < RF^2
    cavity_ga_kirdi=cavity_ga_kirdi+1;    
    else
        continue
    end
        if abs_length>1999 && abs_length_m>1999; continue; end
    
    
    r_i=r_f;
    
    foton_qonusda=1;     foton_diri=1;     foton_muhitda=0;   eski_joy=1; foton_sensetizerda=0;
    
    while (foton_qonusda==1) && (foton_diri==1)
        
        dk(1) = tekislikkacha_masofa(r_i(1), r_i(2), r_i(3),yonalish(1), yonalish(2), yonalish(3),0,0,1,-fc);         %%%%% old %%%%%%
        if sensetizer_bor==0
            dk(2) = tekislikkacha_masofa(r_i(1), r_i(2), r_i(3),yonalish(1), yonalish(2), yonalish(3),0,0,1,-(end_of_pump_cavity));   %%%%% orqa %%%%%%
        end
        if sensetizer_bor==1
            dk(2) = tekislikkacha_masofa(r_i(1), r_i(2), r_i(3),yonalish(1), yonalish(2), yonalish(3),0,0,1,-(end_of_pump_cavity-sensetizer_Z));   %%%%% orqa %%%%%%
        end
        dk(3) = tekislikkacha_masofa(r_i(1), r_i(2), r_i(3),yonalish(1), yonalish(2), yonalish(3),1,0,0,-ik_tamoniX/2);     %%%%% yuqori %%%%%%
        dk(4) = tekislikkacha_masofa(r_i(1), r_i(2), r_i(3),yonalish(1), yonalish(2), yonalish(3),1,0,0,ik_tamoniX/2);      %%%%% past %%%%%%
        dk(5) = tekislikkacha_masofa(r_i(1), r_i(2), r_i(3),yonalish(1), yonalish(2), yonalish(3),0,1,0,-ik_tamoniY/2);      %%%%% chap %%%%%%
        dk(6) = tekislikkacha_masofa(r_i(1), r_i(2), r_i(3),yonalish(1), yonalish(2), yonalish(3),0,1,0,ik_tamoniY/2);        %%%%% ong %%%%%%
        dk(7) = cylindrgacha_masofa_Y(r_i(1), r_i(2), r_i(3), 0, -hk/2, center_lasing_medium_slinder, Rs, yonalish(1), yonalish(2), yonalish(3), hk);
        dk(8) = cylindrgacha_masofa_Y(r_i(1), r_i(2), r_i(3), 0, -hk/2, center_lasing_medium_slinder, rs, yonalish(1), yonalish(2), yonalish(3), hk);
        dk(9) = cylindrgacha_masofa_Y(r_i(1), r_i(2), r_i(3), 0, -hk/2, center_lasing_medium_slinder, Rm, yonalish(1), yonalish(2), yonalish(3), hk);
%         dk(10)=xalqagacha_masofa_Y(r_i(1), r_i(2), r_i(3), 0, center_lasing_medium_slinder, yonalish(1), yonalish(2), yonalish(3),0,1,0,-(-ik_tamoniY/2+0.001),0,Rs);
%         dk(11)=xalqagacha_masofa_Y(r_i(1), r_i(2), r_i(3), 0, center_lasing_medium_slinder, yonalish(1), yonalish(2), yonalish(3),0,1,0,-(ik_tamoniY/2-0.001),0,Rs);
        for ch=1:length(dk); if dk(ch)<0.000000001; dk(ch)=Inf; end; end
        
        [ds, joy_k]=min((dk));
        dk;
        joy_k;
        r_f=r_i+ds*yonalish;
        
        %         if chizish==1;  plot3([r_i(3),r_f(3)],[r_i(2),r_f(2)],[r_i(1),r_f(1)],'Color','r', 'LineWidth',1);   end
        
        if joy_k==1
            if retro==1
                if chizish==1;    plot3([r_i(3),r_f(3)],[r_i(2),r_f(2)],[r_i(1),r_f(1)],'Color','m', 'LineWidth',1);   end
                if r_f(1)^2+r_f(2)^2 < RF^2
                    

                    foton_qonusda=0;  continue;
                end
                n=[0 0 1];
                
                if rand() > Qaytarish_coef
                    
                    foton_qonusda=0;  continue;
                else
                    yonalish=yonalish-2*n*dot(yonalish,n);
                end
                r_i=r_f;  eski_joy=joy_k;
            else
                foton_qonusda=0;  continue;
            end
        end
        
        if sensetizer_bor==0
            
            if joy_k==2
                
                n=[0 0 -1];
                
                if chizish==1;    plot3([r_i(3),r_f(3)],[r_i(2),r_f(2)],[r_i(1),r_f(1)],'Color','m', 'LineWidth',1);   end
                
                if rand() > Qaytarish_coef
                    lost_at_wall=lost_at_wall+1;
                    foton_qonusda=0;  continue;
                else
                    yonalish=yonalish-2*n*dot(yonalish,n);
                end
                r_i=r_f;  eski_joy=joy_k;
            end
        end
        
        if sensetizer_bor==1
            
            if joy_k==2
                
                n=[0 0 -1];
                
                if chizish==1;    plot3([r_i(3),r_f(3)],[r_i(2),r_f(2)],[r_i(1),r_f(1)],'Color','m', 'LineWidth',1);   end
                
                if rand() > qaytish_sinish_ehtimolliqi(yonalish,n,nx, nr)
                    [~,yonalish]=cheg_cos(yonalish, -n,nx, nr);
                    foton_sensetizerda=1;
                    
                else
                    yonalish=yonalish-2*n*dot(yonalish,n);
                    
                end
                r_i=r_f;  eski_joy=joy_k;
            end
            
        end
        
        if joy_k==3
            
            n=[1 0 0];
            
            if chizish==1;    plot3([r_i(3),r_f(3)],[r_i(2),r_f(2)],[r_i(1),r_f(1)],'Color','m', 'LineWidth',1);   end
            
            if rand() > Qaytarish_coef
                lost_at_wall=lost_at_wall+1;
                foton_qonusda=0;  continue;
            else
                yonalish=yonalish-2*n*dot(yonalish,n);
            end
            r_i=r_f;  eski_joy=joy_k;
        end
        
        if joy_k==4
            
            n=[-1 0 0];
            
            if chizish==1;    plot3([r_i(3),r_f(3)],[r_i(2),r_f(2)],[r_i(1),r_f(1)],'Color','m', 'LineWidth',1);   end
            
            if rand() > Qaytarish_coef
                lost_at_wall=lost_at_wall+1;
                foton_qonusda=0;  continue;
            else
                yonalish=yonalish-2*n*dot(yonalish,n);
            end
            r_i=r_f;  eski_joy=joy_k;
        end
        
        if joy_k==5
            
            n=[0 1 0];
            
            if chizish==1;    plot3([r_i(3),r_f(3)],[r_i(2),r_f(2)],[r_i(1),r_f(1)],'Color','m', 'LineWidth',1);   end
            
            if rand() > Qaytarish_coef
               lost_at_wall=lost_at_wall+1;
                foton_qonusda=0;  continue;
            else
                if r_f(1)^2+(r_f(3)-center_lasing_medium_slinder)^2 < Rs^2
                   water_way_loss=water_way_loss+1;
                    foton_qonusda=0;  continue;
                end
                yonalish=yonalish-2*n*dot(yonalish,n);
            end
            r_i=r_f;  eski_joy=joy_k;
        end
        
        if joy_k==6
            
            n=[0 1 0];
            
            if chizish==1;    plot3([r_i(3),r_f(3)],[r_i(2),r_f(2)],[r_i(1),r_f(1)],'Color','m', 'LineWidth',1);   end
            
            if rand() > Qaytarish_coef
                lost_at_wall=lost_at_wall+1;
                foton_qonusda=0;  continue;
            else
                if r_f(1)^2+(r_f(3)-center_lasing_medium_slinder)^2 < Rs^2
                   water_way_loss=water_way_loss+1;
                    foton_qonusda=0;  continue;
                end
                yonalish=yonalish-2*n*dot(yonalish,n);
            end
            r_i=r_f;  eski_joy=joy_k;
        end
        
        if joy_k==7
            
            
            n=[r_f(1)/Rs 0 (r_f(3)-center_lasing_medium_slinder)/Rs];
            
            if eski_joy==8
                if chizish==1;    plot3([r_i(3),r_f(3)],[r_i(2),r_f(2)],[r_i(1),r_f(1)],'Color','b', 'LineWidth',1);   end
                n=-n;
                tushish=abs(acos((dot(yonalish,-n))))*180/pi;
                tola_qaytish=asin(nx/nk)*180/pi;
                
                if (tushish<tola_qaytish) && (rand() > qaytish_sinish_ehtimolliqi(yonalish,n,nk,nx))
                    [~,yonalish]=cheg_cos(yonalish, -n, nk, nx );
                    
                else
                    yonalish=yonalish-2*n*dot(yonalish,n);
                end
                
            else
                if chizish==1;    plot3([r_i(3),r_f(3)],[r_i(2),r_f(2)],[r_i(1),r_f(1)],'Color','m', 'LineWidth',1);   end
                if rand() > qaytish_sinish_ehtimolliqi(yonalish,n, nx, nk )
                    [~,yonalish]=cheg_cos(yonalish, -n, nx, nk );
                    
                else
                    yonalish=yonalish-2*n*dot(yonalish,n);
                end
                
            end
            r_i=r_f;   eski_joy=joy_k;
            
        end
        
        if joy_k==8
            
            n=[r_f(1)/rs 0 (r_f(3)-center_lasing_medium_slinder)/rs];
            
            if eski_joy==7
                if chizish==1;    plot3([r_i(3),r_f(3)],[r_i(2),r_f(2)],[r_i(1),r_f(1)],'Color','b', 'LineWidth',1);   end
                tushish=abs(acos((dot(yonalish,-n))))*180/pi;
                tola_qaytish=asin(ns/nk)*180/pi;
                
                if (tushish<tola_qaytish) && (rand() > qaytish_sinish_ehtimolliqi(yonalish,n,nk,ns))
                    [~,yonalish]=cheg_cos(yonalish, -n, nk, ns );
                else
                    yonalish=yonalish-2*n*dot(yonalish,n);
                    
                end
                
            else
                if chizish==1;    plot3([r_i(3),r_f(3)],[r_i(2),r_f(2)],[r_i(1),r_f(1)],'Color','g', 'LineWidth',1);   end
                n=-n;
                
                if rand() > qaytish_sinish_ehtimolliqi(yonalish,n, ns, nk )
                    [~,yonalish]=cheg_cos(yonalish, -n, ns, nk );
                else
                    yonalish=yonalish-2*n*dot(yonalish,n);
                end
            end
            
            r_i=r_f;            eski_joy=joy_k;
            
        end
        
        if joy_k==9
            
            if chizish==1;    plot3([r_i(3),r_f(3)],[r_i(2),r_f(2)],[r_i(1),r_f(1)],'Color','g', 'LineWidth',1);   end
            n=[r_f(1)/Rm 0 (r_f(3)-center_lasing_medium_slinder)/Rm];
            
            if rand() > qaytish_sinish_ehtimolliqi(yonalish,n,ns, nr)
                [~,yonalish]=cheg_cos(yonalish, -n,ns, nr);
                foton_muhitda=1;
                
            else
                yonalish=yonalish-2*n*dot(yonalish,n);
                
            end
            r_i=r_f;  eski_joy=joy_k;
            
        end
        

        
        while (foton_muhitda==1) && (foton_diri==1)
            
            
            dd(1)=tekislikkacha_masofa(r_i(1), r_i(2), r_i(3),yonalish(1), yonalish(2), yonalish(3),0,1,0,-hk/2);        %%% kristal oldi %%%%%
            dd(2)=tekislikkacha_masofa(r_i(1), r_i(2), r_i(3),yonalish(1), yonalish(2), yonalish(3),0,1,0,hk/2);     %%% kristal orqasi %%%%%
            dd(3)=cylindrgacha_masofa_Y(r_i(1), r_i(2), r_i(3), 0, -hk/2, center_lasing_medium_slinder, Rm, yonalish(1), yonalish(2), yonalish(3), hk);
            
            for ch=1:length(dd); if dd(ch)<0.000000001; dd(ch)=Inf; end; end
            [dx, kerak_joy]=min(dd);
            dd;
            kerak_joy;
            
            if abs_length <= dx; foton_diri=0; yutilganlar=yutilganlar +1;
                
                r_f=r_i+yonalish*abs_length;
%                 scatter3(r_f(3),r_f(2),r_f(1),'fill');
                r_f;
                x_index = round((r_f(1) + Rm)/x_grid_size)+1;
                y_index = round((r_f(2) + hk/2)/y_grid_size)+1;
                z_index = round((r_f(3)-center_lasing_medium_slinder+Rm)/z_grid_size)+1;
                
                E_xyz(x_index,z_index,y_index)=E_xyz(x_index,z_index,y_index)+1;
                
%                 P_x(x_index)=sum(sum(E_xyz(x_index,:,:)));
%                 P_y(z_index)=sum(sum(E_xyz(:,z_index,:)));
%                 P_z(y_index)=sum(sum(E_xyz(:,:,y_index)));
%                 E_xy(x_index,y_index)=E_xy(x_index,y_index)+1;
%                 E_xz(x_index,z_index)=E_xz(x_index,z_index)+1;
%                 E_yz(y_index,z_index)=E_yz(y_index,z_index)+1;
%                 E_x(x_index)=E_x(x_index)+1;
%                 E_y(y_index)=E_y(y_index)+1;
%                 E_z(z_index)=E_z(z_index)+1;
                
                
                 
                if rand < QE
                    
                   eabsorbed_to_heat=eabsorbed_to_heat+(1/ftu-1/wavelength);
                else
                    eabsorbed_to_heat=eabsorbed_to_heat+(1/ftu);
                end
                
                E_Power=E_Power+1/ftu;
                
                r_index = floor (sqrt((r_f(1)^2) + ((r_f(3)-center_lasing_medium_slinder)^2))/r_grid_size)+1;
                y_index_t = floor((r_f(2)+hk/2)/y_d_grid_size)+1;
                
                if (r_f(1)>0)&&((r_f(3)-center_lasing_medium_slinder)>0)
                    teta_index = floor (atan(abs((r_f(3)-center_lasing_medium_slinder)/r_f(1)))/teta_grid_size)+1;
                elseif (r_f(1)<0)&&((r_f(3)-center_lasing_medium_slinder)>0)
                    teta_index = floor ((pi - atan(abs((r_f(3)-center_lasing_medium_slinder)/r_f(1))))/teta_grid_size)+1;
                elseif (r_f(1)<0)&&((r_f(3)-center_lasing_medium_slinder)<0)
                    teta_index = floor ((pi + atan(abs((r_f(3)-center_lasing_medium_slinder)/r_f(1))))/teta_grid_size)+1;
                elseif (r_f(1)>0)&&((r_f(3)-center_lasing_medium_slinder)<0)
                    teta_index = floor ((2*pi - atan(abs((r_f(3)-center_lasing_medium_slinder)/r_f(1))))/teta_grid_size)+1;
                elseif (r_f(1)==0)||((r_f(3)-center_lasing_medium_slinder)==0)
                    teta_index = 1;
                else
                    xato
                end
                E_rtz (r_index, teta_index, y_index_t) = E_rtz (r_index, teta_index, y_index_t) + 1;
                
                if chizish==1
                    plot3([r_i(3),r_f(3)],[r_i(2),r_f(2)],[r_i(1),r_f(1)],'Color','r','LineWidth',1); 
                end
                break;
            else
                abs_length=abs_length-dx;
            end
            
            r_f=r_i+dx*yonalish;
            if chizish==1
                plot3([r_i(3),r_f(3)],[r_i(2),r_f(2)],[r_i(1),r_f(1)],'Color','r','LineWidth',1);
            end
            r_i=r_f;
            
            if kerak_joy==1
                crystall_way_loss=crystall_way_loss+1;
                foton_qonusda=0; foton_muhitda=0;
                
            end
            
            if kerak_joy==2
                crystall_way_loss=crystall_way_loss+1;
                foton_qonusda=0; foton_muhitda=0;
                
            end
            
            
            if kerak_joy==3
                
                n = -[r_f(1)/Rm 0 (r_f(3)-center_lasing_medium_slinder)/Rm];
                
                tushish=abs(acos((dot(yonalish,-n))))*180/pi;
                tola_qaytish=asin(ns/nr)*180/pi;
                
                if (tushish<tola_qaytish) && (rand() > qaytish_sinish_ehtimolliqi(yonalish,n,nr,ns))
                    [~,yonalish]=cheg_cos(yonalish, -n,nr,ns);
                    foton_muhitda=0;
                    if r_f(2)>ik_tamoniY/2
                        crystall_way_loss=crystall_way_loss+1;
                        foton_qonusda=0;
                    end
                    if r_f(2)<-ik_tamoniY/2
                        crystall_way_loss=crystall_way_loss+1;
                        foton_qonusda=0;
                    end
                    eski_joy=16;
                    
                else
                    yonalish=yonalish-2*n*dot(yonalish,n);
                    
                end
                
                r_i=r_f;
                
            end
            
        end
        if sensetizer_bor==1
            counter_5=0;
            while (foton_sensetizerda==1) && (foton_diri==1)
                counter_5=counter_5+1;
                
                db(1) = tekislikkacha_masofa(r_i(1), r_i(2), r_i(3),yonalish(1), yonalish(2), yonalish(3),0,0,1,-(end_of_pump_cavity-sensetizer_Z));         %%%%% old %%%%%%
                db(2) = tekislikkacha_masofa(r_i(1), r_i(2), r_i(3),yonalish(1), yonalish(2), yonalish(3),0,0,1,-(end_of_pump_cavity));   %%%%% orqa %%%%%%
                db(3) = tekislikkacha_masofa(r_i(1), r_i(2), r_i(3),yonalish(1), yonalish(2), yonalish(3),1,0,0,-ik_tamoniX/2);     %%%%% yuqori %%%%%%
                db(4) = tekislikkacha_masofa(r_i(1), r_i(2), r_i(3),yonalish(1), yonalish(2), yonalish(3),1,0,0,ik_tamoniX/2);      %%%%% past %%%%%%
                db(5) = tekislikkacha_masofa(r_i(1), r_i(2), r_i(3),yonalish(1), yonalish(2), yonalish(3),0,1,0,-ik_tamoniY/2);      %%%%% chap %%%%%%
                db(6) = tekislikkacha_masofa(r_i(1), r_i(2), r_i(3),yonalish(1), yonalish(2), yonalish(3),0,1,0,ik_tamoniY/2);        %%%%% ong %%%%%%
                
                for ch=1:length(db); if db(ch)<0.000000001; db(ch)=Inf; end; end
                [dm, joy_m]=min(db);
                db;
                joy_m;
                
                if abs_length_m <= dm;  yutilganlar_m=yutilganlar_m +1;
                    
                    r_f=r_i+yonalish*abs_length_m;
%                     scatter3(r_f(3),r_f(2),r_f(1),'fill');
                    
                    if chizish==1; plot3([r_i(3),r_f(3)],[r_i(2),r_f(2)],[r_i(1),r_f(1)],'Color','r','LineWidth',1); end
                    
                    % fotoning to'lqin uxunliqini aniqlash
                    tasodifiy_son=rand;
                    for i=1:2500
                        if tasodifiy_son<=M(i)
                            ftu=i;  % ftu - fotoning to'lqin uxunliqi daganini bildiradi
                            break;
                        end
                    end
                    ftu;
                    %----------------------------absorption-----------------------------------
                    abs_coef=B(ftu); abs_length=absorption_length(abs_coef);
                    %     if abs_length>1900;  zaya_1_angsat_yutilmidi=zaya_1_angsat_yutilmidi+1; continue; end
                    %------------------------------------------------------------------------
                    
                    abs_length_m=2000;
                    new_m_E=new_m_E +1/ftu;
                    
                    r_i=r_f;
                    psi=(rand(1))*pi;
                    teta=rand(1)*2*pi;
                    yonalish(1)=sin(psi)*cos(teta);
                    yonalish(2)=sin(psi)*sin(teta);
                    yonalish(3)=cos(psi);
                    E_Power_m=E_Power_m+(h_plank*c)/ftu;
                    
                    
%                                         foton_sensetizerda=0;
%                                             foton_qonusda=0;
%                                         break;
                    
                    continue;
                else
                    abs_length_m=abs_length_m-dm;
                    r_f=r_i+dm*yonalish;
                end
                
                if joy_m==1
                    
                    if chizish==1;    plot3([r_i(3),r_f(3)],[r_i(2),r_f(2)],[r_i(1),r_f(1)],'Color','b', 'LineWidth',1);   end
                    
                    n=[0 0 1];
                    
                    if rand() > sigma
                        new_normal = n;
                        qaytish = yonalish-2*n*dot(yonalish,n);
                    else
                        tang1=[1 0 0];
                        tang2=[0 1 0];
                        qaytish = diffuzer(n,tang1,tang2,solid_angle);
                        normal=(qaytish-yonalish);
                        new_normal=normal/norm(normal);
                    end
                    tushish=abs(acos((dot(yonalish,-new_normal))))*180/pi;
                    tola_qaytish=asin(nx/nr)*180/pi;
                    
                    if (tushish<tola_qaytish) && (rand() > qaytish_sinish_ehtimolliqi(yonalish,new_normal,nr,nx))
                        [~,yonalish]=cheg_cos(yonalish, -new_normal,nr,nx);
                        tushishchi=abs(acos((dot(yonalish,-n))))*180/pi;
                        if tushishchi>90
                            yonalish=diffuzer(-n,tang1,tang2,solid_angle);
                        end
                        foton_sensetizerda=0;
                        foton_qonusda=1;
                        
                    else
                        yonalish=qaytish;
                        
                    end
                    
                    r_i=r_f;
                end
                
                if joy_m==2
                    
                    n=[0 0 -1];
                    
                    if chizish==1;    plot3([r_i(3),r_f(3)],[r_i(2),r_f(2)],[r_i(1),r_f(1)],'Color','b', 'LineWidth',1);   end
                    
                    if rand() > Qaytarish_coef
                        
                        lost_at_wall=lost_at_wall+1;
                        foton_qonusda=0;  break;
                    else
                        yonalish=yonalish-2*n*dot(yonalish,n);
                    end
                    r_i=r_f;
                end
                
                if joy_m==3
                    
                    n=[1 0 0];
                    
                    if chizish==1;    plot3([r_i(3),r_f(3)],[r_i(2),r_f(2)],[r_i(1),r_f(1)],'Color','b', 'LineWidth',1);   end
                    
                    if rand() > Qaytarish_coef
                        lost_at_wall=lost_at_wall+1;
                        foton_qonusda=0;  break;
                    else
                        yonalish=yonalish-2*n*dot(yonalish,n);
                    end
                    r_i=r_f;
                end
                
                if joy_m==4
                    
                    n=[-1 0 0];
                    
                    if chizish==1;    plot3([r_i(3),r_f(3)],[r_i(2),r_f(2)],[r_i(1),r_f(1)],'Color','b', 'LineWidth',1);   end
                    
                    if rand() > Qaytarish_coef
                        lost_at_wall=lost_at_wall+1;
                        foton_qonusda=0;  break;
                    else
                        yonalish=yonalish-2*n*dot(yonalish,n);
                    end
                    r_i=r_f;
                end
                
                if joy_m==5
                    
                    n=[0 -1 0];
                    
                    if chizish==1;    plot3([r_i(3),r_f(3)],[r_i(2),r_f(2)],[r_i(1),r_f(1)],'Color','b', 'LineWidth',1);   end
                    
                    if rand() > Qaytarish_coef
                        lost_at_wall=lost_at_wall+1;
                        foton_qonusda=0;  break;
                    else
                        yonalish=yonalish-2*n*dot(yonalish,n);
                    end
                    r_i=r_f;
                end
                
                if joy_m==6
                    
                    n=[0 1 0];
                    
                    if chizish==1;    plot3([r_i(3),r_f(3)],[r_i(2),r_f(2)],[r_i(1),r_f(1)],'Color','b', 'LineWidth',1);   end
                    
                    if rand() > Qaytarish_coef
                        lost_at_wall=lost_at_wall+1;
                        foton_qonusda=0;  break;
                    else
                        yonalish=yonalish-2*n*dot(yonalish,n);
                    end
                    r_i=r_f;
                end
                
                
                
                if counter_5>=100
                    counter_4=counter_4+1;
                    foton_qonusda=0;
                    break;
                end
                
                %                         pause(1)
            end
            
        end
        
    end
    
end



% xlim([fc-0.5 fc+2])
% zlim([-1.2 1.2])
% ylim([-2 2])
modeldan_olingan_yutlish_taqsimoti_1=E_xyz;
modeldan_olingan_yutlish_taqsimoti_11=E_rtz;
Average_wavelength1=1/(Average_E/jami_fotonlar)

effektivlik=yutilganlar/jami_fotonlar
eff_energy=E_Power/E_T
to_heat = eabsorbed_to_heat/E_T
cavity_ga_kirdi/jami_fotonlar

% lost_at_wall/jami_fotonlar
% water_way_loss/jami_fotonlar
% cavitydan_qaytish/jami_fotonlar
% crystall_way_loss/jami_fotonlar
% yutilganlar/jami_fotonlar
% yutilganlar_m/jami_fotonlar
% (lost_at_wall+water_way_loss+cavitydan_qaytish+crystall_way_loss+yutilganlar)/(cavity_ga_kirdi)

toc