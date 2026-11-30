
%% SNELL'S LAW - OPTICAL REFRACTION
% Refraction and Reflection of Light at a Dielectric Interface
%
% Physical model:
% - Monochromatic light
% - Two homogeneous, isotropic, non-magnetic media
% - Planar dielectric interface
% - Lossless media
% - Geometrical optics approximation
%
% Calculations:
% 1. Snell's law
% 2. Reflection and refraction angles
% 3. Critical angle and total internal reflection
% 4. Fresnel coefficients (TE and TM)
% 5. Reflectance and transmittance
% 6. Brewster angle
%
% Author: Douman
% PhD Student in Photonics
% University of Tabriz

clear;
clc;
close all;

%% 1. PHYSICAL PARAMETERS

n1 = 1.00;                 % Refractive index of medium 1 (air)
n2 = 1.50;                 % Refractive index of medium 2 (glass)

theta1_deg = 45;           % Incident angle (degrees)

rayLength = 5;
numberOfAngles = 500;

%% 2. SNELL'S LAW CALCULATION

theta1 = deg2rad(theta1_deg);

% Snell's law:
% n1*sin(theta1) = n2*sin(theta2)

sinTheta2 = (n1/n2)*sin(theta1);

if abs(sinTheta2) <= 1

    theta2 = asin(sinTheta2);
    theta2_deg = rad2deg(theta2);

    totalInternalReflection = false;

else

    theta2 = NaN;
    theta2_deg = NaN;

    totalInternalReflection = true;

end

% Critical angle

if n1 > n2

    thetaCritical = asin(n2/n1);
    thetaCritical_deg = rad2deg(thetaCritical);

else

    thetaCritical_deg = NaN;

end

%% 3. FRESNEL EQUATIONS: TE AND TM POLARIZATIONS

cosTheta1 = cos(theta1);

if ~totalInternalReflection

    cosTheta2 = cos(theta2);

    % TE (s-polarized) reflection coefficient

    rTE = (n1*cosTheta1 - n2*cosTheta2) / ...
          (n1*cosTheta1 + n2*cosTheta2);

    % TM (p-polarized) reflection coefficient

    rTM = (n2*cosTheta1 - n1*cosTheta2) / ...
          (n2*cosTheta1 + n1*cosTheta2);

    % TE and TM transmission coefficients

    tTE = (2*n1*cosTheta1) / ...
          (n1*cosTheta1 + n2*cosTheta2);

    tTM = (2*n1*cosTheta1) / ...
          (n2*cosTheta1 + n1*cosTheta2);

    % Reflectance

    R_TE = abs(rTE)^2;
    R_TM = abs(rTM)^2;

    % Transmittance

    fluxFactor = (n2*cosTheta2)/(n1*cosTheta1);

    T_TE = fluxFactor*abs(tTE)^2;
    T_TM = fluxFactor*abs(tTM)^2;

else

    % Total internal reflection

    R_TE = 1;
    R_TM = 1;

    T_TE = 0;
    T_TM = 0;

end

% Energy conservation

energyError_TE = abs(R_TE + T_TE - 1);
energyError_TM = abs(R_TM + T_TM - 1);

% Brewster angle

if n1 ~= n2

    thetaB_deg = atand(n2/n1);

else

    thetaB_deg = NaN;

end

%% 4. NUMERICAL RESULTS

fprintf('\n');
fprintf('SNELL''S LAW - OPTICAL REFRACTION\n');
fprintf('---------------------------------------------\n');

fprintf('Incident medium refractive index : %.3f\n',n1);
fprintf('Second medium refractive index   : %.3f\n',n2);
fprintf('Incident angle                   : %.2f deg\n',theta1_deg);

if totalInternalReflection

    fprintf('Optical condition                : Total Internal Reflection\n');

else

    fprintf('Refraction angle                 : %.4f deg\n',theta2_deg);
    fprintf('Reflection angle                 : %.4f deg\n',theta1_deg);

end

if ~isnan(thetaCritical_deg)

    fprintf('Critical angle                   : %.4f deg\n',thetaCritical_deg);

else

    fprintf('Critical angle                   : Not applicable\n');

end

fprintf('---------------------------------------------\n');

fprintf('\nFRESNEL COEFFICIENTS\n');
fprintf('---------------------------------------------\n');

fprintf('TE Reflectance (R_TE)            : %.6f\n',R_TE);
fprintf('TM Reflectance (R_TM)            : %.6f\n',R_TM);

fprintf('TE Transmittance (T_TE)          : %.6f\n',T_TE);
fprintf('TM Transmittance (T_TM)          : %.6f\n',T_TM);

fprintf('TE Energy conservation error     : %.2e\n',energyError_TE);
fprintf('TM Energy conservation error     : %.2e\n',energyError_TM);

if ~isnan(thetaB_deg)

    fprintf('Brewster angle                   : %.4f deg\n',thetaB_deg);

end

fprintf('---------------------------------------------\n');

%% 5. FIGURE 1: RAY DIAGRAM

figure('Color','w','Position',[100 100 1000 720]);

hold on;
axis equal;

xMin = -6;
xMax = 6;
yMin = -6;
yMax = 6;

% Medium backgrounds

patch([xMin xMax xMax xMin], ...
      [0 0 yMax yMax], ...
      [0.91 0.95 1.00], ...
      'EdgeColor','none');

patch([xMin xMax xMax xMin], ...
      [yMin yMin 0 0], ...
      [1.00 0.94 0.84], ...
      'EdgeColor','none');

% Interface

plot([xMin xMax],[0 0],'k','LineWidth',2);

% Incident ray

incidentDirection = [sin(theta1),-cos(theta1)];

incidentStart = -rayLength*incidentDirection;

plot([incidentStart(1) 0], ...
     [incidentStart(2) 0], ...
     'b','LineWidth',2.8);

quiver(0.60*incidentStart(1), ...
       0.60*incidentStart(2), ...
       0.12*incidentDirection(1), ...
       0.12*incidentDirection(2), ...
       0,'Color','b','LineWidth',2, ...
       'MaxHeadSize',3);

% Reflected ray

reflectedDirection = [sin(theta1),cos(theta1)];

reflectedEnd = rayLength*reflectedDirection;

plot([0 reflectedEnd(1)], ...
     [0 reflectedEnd(2)], ...
     'Color',[0.00 0.55 0.20], ...
     'LineWidth',2.8);

quiver(0.60*reflectedEnd(1), ...
       0.60*reflectedEnd(2), ...
       0.12*reflectedDirection(1), ...
       0.12*reflectedDirection(2), ...
       0,'Color',[0.00 0.55 0.20], ...
       'LineWidth',2,'MaxHeadSize',3);

% Refracted ray

if ~totalInternalReflection

    refractedDirection = [sin(theta2),-cos(theta2)];

    refractedEnd = rayLength*refractedDirection;

    plot([0 refractedEnd(1)], ...
         [0 refractedEnd(2)], ...
         'Color',[0.85 0.25 0.05], ...
         'LineWidth',2.8);

    quiver(0.60*refractedEnd(1), ...
           0.60*refractedEnd(2), ...
           0.12*refractedDirection(1), ...
           0.12*refractedDirection(2), ...
           0,'Color',[0.85 0.25 0.05], ...
           'LineWidth',2,'MaxHeadSize',3);

end

% Normal line

plot([0 0],[yMin yMax],'k--','LineWidth',1.3);

% Angle arcs

arcRadius = 1.25;

arcAngle = linspace(0,theta1,100);

plot(-arcRadius*sin(arcAngle), ...
      arcRadius*cos(arcAngle), ...
      'b','LineWidth',1.6);

plot(arcRadius*sin(arcAngle), ...
     arcRadius*cos(arcAngle), ...
     'Color',[0.00 0.55 0.20], ...
     'LineWidth',1.6);

if ~totalInternalReflection

    arcAngle2 = linspace(0,theta2,100);

    plot(arcRadius*sin(arcAngle2), ...
        -arcRadius*cos(arcAngle2), ...
        'Color',[0.85 0.25 0.05], ...
        'LineWidth',1.6);

end

% Medium labels

text(-5.5,5.1,'MEDIUM 1: AIR', ...
    'FontSize',13,'FontWeight','bold', ...
    'Color',[0.10 0.25 0.55]);

text(-5.5,-5.1,'MEDIUM 2: GLASS', ...
    'FontSize',13,'FontWeight','bold', ...
    'Color',[0.60 0.30 0.10]);

text(4.5,0.35,sprintf('n_1 = %.2f',n1), ...
    'FontSize',11,'FontWeight','bold');

text(4.5,-0.65,sprintf('n_2 = %.2f',n2), ...
    'FontSize',11,'FontWeight','bold');

% Angle labels

text(-1.65,1.15, ...
    sprintf('\\theta_1 = %.1f^\\circ',theta1_deg), ...
    'Color','b','FontSize',11,'FontWeight','bold');

text(1.05,1.15, ...
    sprintf('\\theta_r = %.1f^\\circ',theta1_deg), ...
    'Color',[0.00 0.55 0.20], ...
    'FontSize',11,'FontWeight','bold');

if ~totalInternalReflection

    text(0.65,-1.45, ...
        sprintf('\\theta_2 = %.2f^\\circ',theta2_deg), ...
        'Color',[0.85 0.25 0.05], ...
        'FontSize',11,'FontWeight','bold');

else

    text(1,-2,'Total Internal Reflection', ...
        'Color','r','FontSize',12,'FontWeight','bold');

end

plot(0,0,'ko','MarkerFaceColor','k','MarkerSize',5);

xlabel('x (arbitrary units)');
ylabel('y (arbitrary units)');

title('Snell''s Law: Reflection and Refraction', ...
      'FontSize',15,'FontWeight','bold');

xlim([xMin xMax]);
ylim([yMin yMax]);

set(gca,'FontName','Arial', ...
        'FontSize',11,'LineWidth',1.1);

grid on;
box on;
hold off;

%% 6. FIGURE 2: REFRACTION ANGLE VS INCIDENT ANGLE

incidentAngles = linspace(0,90,numberOfAngles);

sinRefractedAngles = (n1/n2)*sind(incidentAngles);

validAngles = abs(sinRefractedAngles) <= 1;

refractedAngles = NaN(size(incidentAngles));

refractedAngles(validAngles) = ...
    asind(sinRefractedAngles(validAngles));

figure('Color','w','Position',[150 150 900 650]);

plot(incidentAngles,refractedAngles, ...
    'b','LineWidth',2.5);

hold on;

plot(incidentAngles,incidentAngles, ...
    'k--','LineWidth',1.5);

if ~totalInternalReflection

    plot(theta1_deg,theta2_deg, ...
        'ro','MarkerSize',9,'MarkerFaceColor','r');

end

xlabel('Incident Angle, \theta_1 (degrees)');
ylabel('Refraction Angle, \theta_2 (degrees)');

title('Snell''s Law: Refraction Angle vs Incident Angle', ...
      'FontSize',14,'FontWeight','bold');

legend('Snell''s Law','\theta_2 = \theta_1', ...
       'Selected operating point', ...
       'Location','northwest');

xlim([0 90]);
ylim([0 90]);

grid on;
box on;

set(gca,'FontName','Arial', ...
        'FontSize',11,'LineWidth',1.1);

hold off;

%% 7. FIGURE 3: FRESNEL REFLECTANCE AND TRANSMITTANCE

incidentAnglesF = linspace(0,89.9,1000);

sinTheta2F = (n1/n2)*sind(incidentAnglesF);

validF = abs(sinTheta2F) <= 1;

theta2F = NaN(size(incidentAnglesF));

theta2F(validF) = asind(sinTheta2F(validF));

cosTheta1F = cosd(incidentAnglesF);
cosTheta2F = cosd(theta2F);

rTE_F = NaN(size(incidentAnglesF));
rTM_F = NaN(size(incidentAnglesF));

tTE_F = NaN(size(incidentAnglesF));
tTM_F = NaN(size(incidentAnglesF));

rTE_F(validF) = ...
    (n1*cosTheta1F(validF)-n2*cosTheta2F(validF)) ./ ...
    (n1*cosTheta1F(validF)+n2*cosTheta2F(validF));

rTM_F(validF) = ...
    (n2*cosTheta1F(validF)-n1*cosTheta2F(validF)) ./ ...
    (n2*cosTheta1F(validF)+n1*cosTheta2F(validF));

tTE_F(validF) = ...
    (2*n1*cosTheta1F(validF)) ./ ...
    (n1*cosTheta1F(validF)+n2*cosTheta2F(validF));

tTM_F(validF) = ...
    (2*n1*cosTheta1F(validF)) ./ ...
    (n2*cosTheta1F(validF)+n1*cosTheta2F(validF));

R_TE_F = abs(rTE_F).^2;
R_TM_F = abs(rTM_F).^2;

fluxFactorF = (n2*cosTheta2F)./(n1*cosTheta1F);

T_TE_F = fluxFactorF.*abs(tTE_F).^2;
T_TM_F = fluxFactorF.*abs(tTM_F).^2;

figure('Color','w','Position',[150 100 1100 650]);

% Reflectance subplot

subplot(1,2,1);

plot(incidentAnglesF,R_TE_F,'b','LineWidth',2.3);
hold on;

plot(incidentAnglesF,R_TM_F,'r','LineWidth',2.3);

if ~isnan(thetaB_deg)

    xline(thetaB_deg,'k--','Brewster angle', ...
        'LineWidth',1.2);

end

xlabel('Incident Angle (degrees)');
ylabel('Reflectance');

title('Fresnel Reflectance');

legend('TE (s-polarization)', ...
       'TM (p-polarization)', ...
       'Location','northwest');

xlim([0 90]);
ylim([0 1]);

grid on;
box on;

set(gca,'FontName','Arial','FontSize',11,'LineWidth',1.1);

% Transmittance subplot

subplot(1,2,2);

plot(incidentAnglesF,T_TE_F,'b','LineWidth',2.3);
hold on;

plot(incidentAnglesF,T_TM_F,'r','LineWidth',2.3);

xlabel('Incident Angle (degrees)');
ylabel('Transmittance');

title('Fresnel Transmittance');

legend('TE (s-polarization)', ...
       'TM (p-polarization)', ...
       'Location','southwest');

xlim([0 90]);
ylim([0 1]);

grid on;
box on;

set(gca,'FontName','Arial','FontSize',11,'LineWidth',1.1);

sgtitle('Fresnel Equations: TE and TM Polarizations', ...
    'FontSize',15,'FontWeight','bold');

%% 8. SAVE RESULTS

outputFolder = fullfile(pwd,'Results');

if ~exist(outputFolder,'dir')
    mkdir(outputFolder);
end

exportgraphics(figure(1), ...
    fullfile(outputFolder,'01_Ray_Diagram.png'), ...
    'Resolution',300);

exportgraphics(figure(2), ...
    fullfile(outputFolder,'02_Refraction_Angle.png'), ...
    'Resolution',300);

exportgraphics(figure(3), ...
    fullfile(outputFolder,'03_Fresnel_Coefficients.png'), ...
    'Resolution',300);

fprintf('\nSimulation completed successfully.\n');
fprintf('Three figures exported at 300 DPI.\n');
fprintf('Results saved in: %s\n',outputFolder);
