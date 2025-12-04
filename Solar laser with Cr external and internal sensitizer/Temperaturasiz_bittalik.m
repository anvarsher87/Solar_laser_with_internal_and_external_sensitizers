
% clear all; close all;



% load('distrub_NdYAG_Retro_14_06_2025_2.5sm1.3sm500mln.mat')
% load('distrub_NdYAG_Retro_50ems_14_06_2025_2.5sm1.3sm500mln.mat')
% load('distrub_NdYAG_Retro_325ems_14_06_2025_2.5sm1.3sm500mln.mat')
% load('distrub_CrNdYAG_Retro_14_06_2025_2.5sm1.3sm500mln.mat')
% load('distrub_NdYAG_Retro_12_07_2025_2.5sm1.5sm.mat')
load('distrub_CrNdYAG_Retro_22_08_2025_2.5sm1.5sm2sm.mat')
% load('distrub_NdYAG_Retro_22_08_2025_2.5sm1.5sm2sm.mat')
% load('distrub_NdYAG_Retro_22_08_2025_2.5sm1.5sm2sm_with_alexandrite.mat')

quantum_yeald_ce = 0.86;
pump_efficiency =  quantum_yeald_ce*0.1683
radius_of_crystal=0.45;
internal_loss_c= 0.004; % for Ce:Nd:YAG
E_xyz=modeldan_olingan_yutlish_taqsimoti_1;
size_of_array = size(E_xyz);
T=zeros(size_of_array)+293; % for Ce:Nd:YAG

%----------------describing an active medium-------------------------------
Length_of_crystal=3.5;    % in sm
refractive_index=1.8;      % of the active medium
%----------------describing a cavity parameters----------------------------
length_of_cavity = 15;    % in sm, this is free space inside the cavity
ref_coef_of_exit_mirror=0.95;  % reflection
tran_coef_of_exit_mirror1=0.000; % transmission
tran_coef_of_exit_mirror2=1-ref_coef_of_exit_mirror; % transmission
%----------------------Griding---------------------------------------------

x=linspace(-radius_of_crystal,radius_of_crystal, size_of_array(1)); y=x;  % this devision is comes from T calcualtion
z=linspace(0,Length_of_crystal, size_of_array(3));

[X,Y,Z] = meshgrid(x,y,z);
% kristal_turi=modelda_ishlatilgan_kristal;
kristal_turi="Ce:Nd:YAG";
%----------------describing pumping rate-----------------------------------
Max_power=3000;      % in W
plank=6.62607004e-34;   % metre^2 kg / s
ave_wavelength_pump=8.8e-7;     % in metres
laser_wavelength=1.064e-6;  % in metres
speed_light=3e+8;
pump_dist_x_y_z = E_xyz;
pump_dist_x_y=trapz(z,pump_dist_x_y_z,3);
sum_pump = trapz(y,trapz(x,pump_dist_x_y,2));
pump_dist_x_y_z_normalized=pump_dist_x_y_z./sum_pump;
%------------------------------------------------------------------------------
% Ve  - effective volume of the mode in the cavity
w0 = 0.95*radius_of_crystal; % shu overlap koyfisentini ni o'zgartirish yoki hisoblab ko'rish masalasi ochiq turibdi
ll=linspace(0,length_of_cavity, size_of_array(3));
for k=1:length(ll)
    for i=1:length(x)
        for j=1:length(y)
            if x(i)^2+y(j)^2>w0^2
                mode_dist_x_y_z(i,j,k)=0;
            else
                mode_dist_x_y_z(i,j,k)=exp(-2.*(0*x(i).^2+0*y(j).^2)./w0).*(0*ll(k)+1);
            end
            
        end
    end
end
mode_dist_x_y=trapz(ll,mode_dist_x_y_z,3);
sum_mode_cavity = trapz(y,trapz(x,mode_dist_x_y,2));

%------------------------------------------------------------------------------
% Ve  - effective volume of the mode inside the rod
for k=1:length(z)
    for i=1:length(x)
        for j=1:length(y)
            if x(i)^2+y(j)^2>w0^2
                mode_dist_x_y_z(i,j,k)=0;
            else
                mode_dist_x_y_z(i,j,k)=exp(-2.*(0*x(i).^2+0*y(j).^2)./w0).*(0*z(k)+1);
            end
        end
    end
end
mode_dist_x_y=trapz(z,mode_dist_x_y_z,3);
sum_mode_rod = refractive_index*trapz(y,trapz(x,mode_dist_x_y,2));
%--------------------------------------------------------------------------

Ve=sum_mode_rod+sum_mode_cavity; % Effective volume

% --------------------------------------------------------------------------
loss_at_mirror1=-log(1-tran_coef_of_exit_mirror1);
loss_at_mirror2=-log(1-tran_coef_of_exit_mirror2);
a=0.002; Li=internal_loss_c*Length_of_crystal;
internal_loss=-log(1-a)-log(1-Li);   % Zvelto 7.2.7
loss=internal_loss+(loss_at_mirror1+loss_at_mirror2)/2;
% --------------------------------------------------------------------------
Optical_length = (refractive_index)*Length_of_crystal+1*length_of_cavity;
photon_lifetime=Optical_length/loss/speed_light; tauc=photon_lifetime;
%--------------------------------------------------------------------------
laser_level_lifetime=230.0e-06;  tau=laser_level_lifetime; % in sec
Nt=1.38e+20; sigma_em=2.8e-19;

P_input=100:100:Max_power;
% % % % % % linspace(0, Max_power,30);
tic;
for step=1:length(P_input)
    
%     T=zeros(size_of_array)+293+5*step;
    
    total_numer_of_pump_photons=P_input(step)*1/(plank*speed_light/ave_wavelength_pump);
    
    cavity_photons_0=total_numer_of_pump_photons*pump_efficiency*tauc;
    
    Rate_pump =  pump_efficiency * total_numer_of_pump_photons.*pump_dist_x_y_z./sum_pump;
    
    %T=temperature_distribution(X,Y,Z, radius_of_crystal, P_input(step)*pump_efficiency,pump_size,mh,alfa,K,Tc, h);
    P_input_c=P_input(step);
    
    %     Teplorod_end_pumping_P_variable1;
    %
    %     aylantirgich;
    %
    %     T=T_x_y_z;
    %     Tmax=max(max(max(T)))
    %     hgfhfh
    step
    %     f=ab_cross_section(T)./sm_cross_section(T);
    f=sigma_absorption_thermal_population (T)/sigma_em;
    
    lup=0;
    while lup < 50 %cavity_photons-cavity_photons0
        under_integral_x_y_z = (Rate_pump.*tau.*(1+f)-f.*Nt)./((1+f).*tau+Ve./(cavity_photons_0.*speed_light.*sigma_em.*mode_dist_x_y_z));
        
        under_integral_x_y_z(isnan(under_integral_x_y_z))=0;
        under_integral_x_y=trapz(z,under_integral_x_y_z,3);
        cavity_photons = photon_lifetime*trapz(y,trapz(x,under_integral_x_y,2));
        lup=lup+1;
        cavity_photons_0=cavity_photons;
        %         pause
    end
    
    if cavity_photons<0
        cavity_photons=0;
    end
    out_cavity_photons(step)=cavity_photons;
end
Pout=(loss_at_mirror2*speed_light/2/Optical_length) * out_cavity_photons  * (plank*speed_light/laser_wavelength);
plot(P_input,Pout, 'r--')
hold on
grid on

xlabel('Pump power [W]','FontSize',14,'FontWeight','bold');
ylabel('Output power [W]','FontSize',14,'FontWeight','bold');

