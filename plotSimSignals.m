%% Load Data Files


rollDataLQR = 'LQRnonlinearRollStep.mat';
rollDataLQI = 'LQInonlinearRollStep.mat';
rollDataMPC = 'MPCnonlinearRollStep.mat';
pitchDataLQR = 'LQRnonlinearPitchStep.mat';
pitchDataLQI = 'LQInonlinearPitchStep.mat';
pitchDataMPC = 'MPCnonlinearPitchStep.mat';
yawDataLQR = 'LQRnonlinearYawStep.mat';
yawDataLQI = 'LQInonlinearYawStep.mat';
yawDataMPC = 'MPCnonlinearYawStep.mat';

rollDataLQR_sine = 'LQRnonlinearRollSine.mat';
rollDataLQI_sine = 'LQInonlinearRollSine.mat';
rollDataMPC_sine = 'MPCnonlinearRollSine.mat';
pitchDataLQR_sine = 'LQRnonlinearPitchSine.mat';
pitchDataLQI_sine = 'LQInonlinearPitchSine.mat';
pitchDataMPC_sine = 'MPCnonlinearPitchSine.mat';
yawDataLQR_sine = 'LQRnonlinearYawSine.mat';
yawDataLQI_sine = 'LQInonlinearYawSine.mat';
yawDataMPC_sine = 'MPCnonlinearYawSine.mat';

MPCCoupled = 'MPCnonlinearCoupledStep.mat';
LQICoupled = 'LQInonlinearCoupledStep.mat';
LQRCoupled = 'LQRnonlinearCoupledStep.mat';


% Define colors (Paul Tol colorblind-safe palette)
cRef = [0    0.45 0.70];  % Blue
cMPC = [0.80 0.20 0.60];  % Mangenta
cLQR = [0.85 0.33 0.10];  % Orange
cLQI = [0.47 0.67 0.19];  % Green

%% Plotting Sinusoidal Reference Signals
figure(1);

fig = figure(1);
fig.Units = 'centimeters';
fig.Position = [5 5 20 18];  % [left bottom width height]

subplot(3,1,3);
load(rollDataMPC_sine);
phiRef    = deg2rad(out.referenceSignals.signals.values(:,3));
phiActual = deg2rad(out.outputSignals.signals.values(:,3));
t         = out.outputSignals.time;

plot(t, phiRef,    '-', 'Color', cRef, 'LineWidth', 1.2); hold on;
plot(t, phiActual, '-',  'Color', cMPC, 'LineWidth', 1.2);

load(rollDataLQR_sine);
phiActual   = deg2rad(out.outputSignals.signals.values(:,3));
t           = out.outputSignals.time;

plot(t, phiActual, '-', 'Color', cLQR, 'LineWidth', 1.2);

load(rollDataLQI_sine);
phiActual   = deg2rad(out.outputSignals.signals.values(:,3));
t           = out.outputSignals.time;

plot(t, phiActual, '-',  'Color', cLQI, 'LineWidth', 1.2);
ylabel('$\phi$ [rad]');
xlabel('$t$ [s]');
legend({'$\phi_{ref}$','$\phi_{MPC}$','$\phi_{LQR}$','$\phi_{LQI}$'});
ylim([-1.1 1.1]); grid on;

subplot(3,1,2);
load(pitchDataMPC_sine);
thetaRef    = deg2rad(out.referenceSignals.signals.values(:,2));
thetaActual = deg2rad(out.outputSignals.signals.values(:,2));
t           = out.outputSignals.time;

plot(t, thetaRef,    '-', 'Color', cRef, 'LineWidth', 1.2); hold on;
plot(t, thetaActual, '-',  'Color', cMPC, 'LineWidth', 1.2);

load(pitchDataLQR_sine);
thetaActual = deg2rad(out.outputSignals.signals.values(:,2));
t           = out.outputSignals.time;

plot(t, thetaActual, '-', 'Color', cLQR, 'LineWidth', 1.2);

load(pitchDataLQI_sine);
thetaActual = deg2rad(out.outputSignals.signals.values(:,2));
t           = out.outputSignals.time;

plot(t, thetaActual, '-',  'Color', cLQI, 'LineWidth', 1.2);
ylabel('$\theta$ [rad]');
legend({'$\theta_{ref}$','$\theta_{MPC}$','$\theta_{LQR}$','$\theta_{LQI}$'});
ylim([-1.1 1.1]); grid on;

subplot(3,1,1);
load(yawDataMPC_sine);
psiRef      = deg2rad(out.referenceSignals.signals.values(:,1));
psiActual   = deg2rad(out.outputSignals.signals.values(:,1));
t           = out.outputSignals.time;

plot(t, psiRef,    '-', 'Color', cRef, 'LineWidth', 1.2); hold on;
plot(t, psiActual, '-',  'Color', cMPC, 'LineWidth', 1.2);

load(yawDataLQR_sine);
psiActual   = deg2rad(out.outputSignals.signals.values(:,1));
t           = out.outputSignals.time;

plot(t, psiActual, '-', 'Color', cLQR, 'LineWidth', 1.2);

load(yawDataLQI_sine);
psiActual   = deg2rad(out.outputSignals.signals.values(:,1));
t           = out.outputSignals.time;

plot(t, psiActual, '-',  'Color', cLQI, 'LineWidth', 1.2);
ylabel('$\psi$ [rad]');
legend({'$\psi_{ref}$','$\psi_{MPC}$','$\psi_{LQR}$','$\psi_{LQI}$'});
ylim([-1.1 1.1]); grid on;


%% Plotting Step Responses
figure(2);

fig = figure(2);
fig.Units = 'centimeters';
fig.Position = [5 5 20 18];  % [left bottom width height]

subplot(3,1,3);
load(rollDataMPC);
phiRef      = deg2rad(out.referenceSignals.signals.values(:,3));
phiActual   = deg2rad(out.outputSignals.signals.values(:,3));
t           = out.outputSignals.time;
plot(t, phiRef,    '-', 'Color', cRef, 'LineWidth', 1.5); hold on;
plot(t, phiActual, '-',  'Color', cMPC, 'LineWidth', 1.5);
load(rollDataLQR);
phiActual   = deg2rad(out.outputSignals.signals.values(:,3));
t           = out.outputSignals.time;
plot(t, phiActual, '-', 'Color', cLQR, 'LineWidth', 1.5);
load(rollDataLQI);
phiActual   = deg2rad(out.outputSignals.signals.values(:,3));
t           = out.outputSignals.time;
plot(t, phiActual, '-',  'Color', cLQI, 'LineWidth', 1.5);
ylabel('$\phi$ [rad]');
xlabel('$t$ [s]');
legend({'$\phi_{ref}$','$\phi_{MPC}$','$\phi_{LQR}$','$\phi_{LQI}$'});
ylim([-0.05 0.25]); grid on;

subplot(3,1,2);
load(pitchDataMPC);
thetaRef    = deg2rad(out.referenceSignals.signals.values(:,2));
thetaActual = deg2rad(out.outputSignals.signals.values(:,2));
t           = out.outputSignals.time;
plot(t, thetaRef,    '-', 'Color', cRef, 'LineWidth', 1.5); hold on;
plot(t, thetaActual, '-',  'Color', cMPC, 'LineWidth', 1.5);
load(pitchDataLQR);
thetaActual = deg2rad(out.outputSignals.signals.values(:,2));
t           = out.outputSignals.time;
plot(t, thetaActual, '-', 'Color', cLQR, 'LineWidth', 1.5);
load(pitchDataLQI);
thetaActual = deg2rad(out.outputSignals.signals.values(:,2));
t           = out.outputSignals.time;
plot(t, thetaActual, '-',  'Color', cLQI, 'LineWidth', 1.5);
ylabel('$\theta$ [rad]');
legend({'$\theta_{ref}$','$\theta_{MPC}$','$\theta_{LQR}$','$\theta_{LQI}$'});
ylim([-0.05 0.25]); grid on;

subplot(3,1,1);
load(yawDataMPC);
psiRef      = deg2rad(out.referenceSignals.signals.values(:,1));
psiActual   = deg2rad(out.outputSignals.signals.values(:,1));
t           = out.outputSignals.time;
plot(t, psiRef,    '-', 'Color', cRef, 'LineWidth', 1.5); hold on;
plot(t, psiActual, '-',  'Color', cMPC, 'LineWidth', 1.5);
load(yawDataLQR);
psiActual   = deg2rad(out.outputSignals.signals.values(:,1));
t           = out.outputSignals.time;
plot(t, psiActual, '-', 'Color', cLQR, 'LineWidth', 1.5);
load(yawDataLQI);
psiActual   = deg2rad(out.outputSignals.signals.values(:,1));
t           = out.outputSignals.time;
plot(t, psiActual, '-',  'Color', cLQI, 'LineWidth', 1.5);
ylabel('$\psi$ [rad]');
legend({'$\psi_{ref}$','$\psi_{MPC}$','$\psi_{LQR}$','$\psi_{LQI}$'});
ylim([-0.05 0.25]); grid on;


%% Plotting Sinusoidal Errors
figure(3);

fig = figure(3);
fig.Units = 'centimeters';
fig.Position = [5 5 20 18];  % [left bottom width height]

subplot(3,1,3);
load(rollDataMPC_sine);
phiRef      = deg2rad(out.referenceSignals.signals.values(:,3));
phiActual   = deg2rad(out.outputSignals.signals.values(:,3));
t           = out.outputSignals.time;
plot(t, phiRef-phiActual, '-',  'Color', cMPC, 'LineWidth', 1.5); hold on;
load(rollDataLQR_sine);
phiRef      = deg2rad(out.referenceSignals.signals.values(:,3));
phiActual   = deg2rad(out.outputSignals.signals.values(:,3));
t           = out.outputSignals.time;
plot(t, phiRef-phiActual, '-', 'Color', cLQR, 'LineWidth', 1.5);
load(rollDataLQI_sine);
phiRef      = deg2rad(out.outputSignals.signals.values(:,3));
phiActual   = deg2rad(out.outputSignals.signals.values(:,3));
t           = out.outputSignals.time;
plot(t, phiRef-phiActual, '-',  'Color', cLQI, 'LineWidth', 1.5);
ylabel('$e_{\phi}$ [rad]');
xlabel('$t$ [s]');
legend({'$e_{\phi_{MPC}}$','$e_{\phi_{LQR}}$','$e_{\phi_{LQI}}$'});
ylim([-0.5 0.5]); grid on;

subplot(3,1,2);
load(pitchDataMPC_sine);
thetaRef    = deg2rad(out.referenceSignals.signals.values(:,2));
thetaActual = deg2rad(out.outputSignals.signals.values(:,2));
t           = out.outputSignals.time;
plot(t, thetaRef-thetaActual, '-',  'Color', cMPC, 'LineWidth', 1.5); hold on;
load(pitchDataLQR_sine);
thetaRef    = deg2rad(out.outputSignals.signals.values(:,2));
thetaActual = deg2rad(out.outputSignals.signals.values(:,2));
t           = out.outputSignals.time;
plot(t, thetaRef-thetaActual, '-', 'Color', cLQR, 'LineWidth', 1.5);
load(pitchDataLQI_sine);
thetaRef    = deg2rad(out.referenceSignals.signals.values(:,2));
thetaActual = deg2rad(out.outputSignals.signals.values(:,2));
t           = out.outputSignals.time;
plot(t, thetaRef-thetaActual, '-',  'Color', cLQI, 'LineWidth', 1.5);
ylabel('$e_{\theta}$ [rad]');
legend({'$e_{\theta_{MPC}}$','$e_{\theta_{LQR}}$','$e_{\theta_{LQI}}$'});
ylim([-0.5 0.5]); grid on;

subplot(3,1,1);
load(yawDataMPC_sine);
psiRef      = deg2rad(out.referenceSignals.signals.values(:,1));
psiActual   = deg2rad(out.outputSignals.signals.values(:,1));
t           = out.outputSignals.time;
plot(t, psiRef-psiActual, '-',  'Color', cMPC, 'LineWidth', 1.5); hold on;
load(yawDataLQR_sine);
psiRef      = deg2rad(out.outputSignals.signals.values(:,1));
psiActual   = deg2rad(out.outputSignals.signals.values(:,1));
t           = out.outputSignals.time;
plot(t, psiRef-psiActual, '-', 'Color', cLQR, 'LineWidth', 1.5);
load(yawDataLQI_sine);
psiRef      = deg2rad(out.referenceSignals.signals.values(:,1));
psiActual   = deg2rad(out.outputSignals.signals.values(:,1));
t           = out.outputSignals.time;
plot(t, psiRef-psiActual, '-',  'Color', cLQI, 'LineWidth', 1.5);
ylabel('$e_{\psi}$ [rad]');
legend({'$e_{\psi_{MPC}}$','$e_{\psi_{LQR}}$','$e_{\psi_{LQI}}$'});
ylim([-0.5 0.5]); grid on;

%% Plotting Step Errors
figure(4);

fig = figure(4);
fig.Units = 'centimeters';
fig.Position = [5 5 20 18];  % [left bottom width height]

subplot(3,1,3);
load(rollDataMPC);
phiRef      = deg2rad(out.referenceSignals.signals.values(:,3));
phiActual   = deg2rad(out.outputSignals.signals.values(:,3));
t           = out.outputSignals.time;
plot(t, phiRef-phiActual, '-',  'Color', cMPC, 'LineWidth', 1.5); hold on;
load(rollDataLQR);
phiRef      = deg2rad(out.referenceSignals.signals.values(:,3));
phiActual   = deg2rad(out.outputSignals.signals.values(:,3));
t           = out.outputSignals.time;
plot(t, phiRef-phiActual, '-', 'Color', cLQR, 'LineWidth', 1.5);
load(rollDataLQI);
phiRef      = deg2rad(out.outputSignals.signals.values(:,3));
phiActual   = deg2rad(out.outputSignals.signals.values(:,3));
t           = out.outputSignals.time;
plot(t, phiRef-phiActual, '-',  'Color', cLQI, 'LineWidth', 1.5);
ylabel('$e_{\phi}$ [rad]');
xlabel('$t$ [s]');
legend({'$e_{\phi_{MPC}}$','$e_{\phi_{LQR}}$','$e_{\phi_{LQI}}$'});
ylim([-0.5 0.5]); grid on;

subplot(3,1,2);
load(pitchDataMPC);
thetaRef    = deg2rad(out.referenceSignals.signals.values(:,2));
thetaActual = deg2rad(out.outputSignals.signals.values(:,2));
t           = out.outputSignals.time;
plot(t, thetaRef-thetaActual, '-',  'Color', cMPC, 'LineWidth', 1.5); hold on;
load(pitchDataLQR);
thetaRef    = deg2rad(out.outputSignals.signals.values(:,2));
thetaActual = deg2rad(out.outputSignals.signals.values(:,2));
t           = out.outputSignals.time;
plot(t, thetaRef-thetaActual, '-', 'Color', cLQR, 'LineWidth', 1.5);
load(pitchDataLQI);
thetaRef    = deg2rad(out.referenceSignals.signals.values(:,2));
thetaActual = deg2rad(out.outputSignals.signals.values(:,2));
t           = out.outputSignals.time;
plot(t, thetaRef-thetaActual, '-',  'Color', cLQI, 'LineWidth', 1.5);
ylabel('$e_{\theta}$ [rad]');
legend({'$e_{\theta_{MPC}}$','$e_{\theta_{LQR}}$','$e_{\theta_{LQI}}$'});
ylim([-0.5 0.5]); grid on;

subplot(3,1,1);
load(yawDataMPC);
psiRef      = deg2rad(out.referenceSignals.signals.values(:,1));
psiActual   = deg2rad(out.outputSignals.signals.values(:,1));
t           = out.outputSignals.time;
plot(t, psiRef-psiActual, '-',  'Color', cMPC, 'LineWidth', 1.5); hold on;
load(yawDataLQR);
psiRef      = deg2rad(out.outputSignals.signals.values(:,1));
psiActual   = deg2rad(out.outputSignals.signals.values(:,1));
t           = out.outputSignals.time;
plot(t, psiRef-psiActual, '-', 'Color', cLQR, 'LineWidth', 1.5);
load(yawDataLQI);
psiRef      = deg2rad(out.referenceSignals.signals.values(:,1));
psiActual   = deg2rad(out.outputSignals.signals.values(:,1));
t           = out.outputSignals.time;
plot(t, psiRef-psiActual, '-',  'Color', cLQI, 'LineWidth', 1.5);
ylabel('$e_{\psi}$ [rad]');
legend({'$e_{\psi_{MPC}}$','$e_{\psi_{LQR}}$','$e_{\psi_{LQI}}$'});
ylim([-0.5 0.5]); grid on;

%% Plotting Coupled Step Responses
figure(5);

fig = figure(5);
fig.Units = 'centimeters';
fig.Position = [5 5 20 18];  % [left bottom width height]

subplot(3,1,3);
load(MPCCoupled);
phiRef      = deg2rad(out.referenceSignals.signals.values(:,3));
phiActual   = deg2rad(out.outputSignals.signals.values(:,3));
t           = out.outputSignals.time;
plot(t, phiRef,    '-', 'Color', cRef, 'LineWidth', 1.5); hold on;
plot(t, phiActual, '-',  'Color', cMPC, 'LineWidth', 1.5);
load(LQRCoupled);
phiActual   = deg2rad(out.outputSignals.signals.values(:,3));
t           = out.outputSignals.time;
plot(t, phiActual, '-', 'Color', cLQR, 'LineWidth', 1.5);
load(LQICoupled);
phiActual   = deg2rad(out.outputSignals.signals.values(:,3));
t           = out.outputSignals.time;
plot(t, phiActual, '-',  'Color', cLQI, 'LineWidth', 1.5);
ylabel('$\phi$ [rad]');
xlabel('$t$ [s]');
legend({'$\phi_{ref}$','$\phi_{MPC}$','$\phi_{LQR}$','$\phi_{LQI}$'});
ylim([-0.2 0.2]); grid on;

subplot(3,1,2);
load(MPCCoupled);
thetaRef    = deg2rad(out.referenceSignals.signals.values(:,2));
thetaActual = deg2rad(out.outputSignals.signals.values(:,2));
t           = out.outputSignals.time;
plot(t, thetaRef,    '-', 'Color', cRef, 'LineWidth', 1.5); hold on;
plot(t, thetaActual, '-',  'Color', cMPC, 'LineWidth', 1.5);
load(LQRCoupled);
thetaActual = deg2rad(out.outputSignals.signals.values(:,2));
t           = out.outputSignals.time;
plot(t, thetaActual, '-', 'Color', cLQR, 'LineWidth', 1.5);
load(LQICoupled);
thetaActual = deg2rad(out.outputSignals.signals.values(:,2));
t           = out.outputSignals.time;
plot(t, thetaActual, '-',  'Color', cLQI, 'LineWidth', 1.5);
ylabel('$\theta$ [rad]');
legend({'$\theta_{ref}$','$\theta_{MPC}$','$\theta_{LQR}$','$\theta_{LQI}$'});
ylim([-0.2 0.2]); grid on;

subplot(3,1,1);
load(MPCCoupled);
psiRef      = deg2rad(out.referenceSignals.signals.values(:,1));
psiActual   = deg2rad(out.outputSignals.signals.values(:,1));
t           = out.outputSignals.time;
plot(t, psiRef,    '-', 'Color', cRef, 'LineWidth', 1.5); hold on;
plot(t, psiActual, '-',  'Color', cMPC, 'LineWidth', 1.5);
load(LQRCoupled);
psiActual   = deg2rad(out.outputSignals.signals.values(:,1));
t           = out.outputSignals.time;
plot(t, psiActual, '-', 'Color', cLQR, 'LineWidth', 1.5);
load(LQICoupled);
psiActual   = deg2rad(out.outputSignals.signals.values(:,1));
t           = out.outputSignals.time;
plot(t, psiActual, '-',  'Color', cLQI, 'LineWidth', 1.5);
ylabel('$\psi$ [rad]');
legend({'$\psi_{ref}$','$\psi_{MPC}$','$\psi_{LQR}$','$\psi_{LQI}$'});
ylim([-0.4 0.4]); grid on;

%% Plotting Input Signals
figure(6);

fig = figure(6);
fig.Units = 'centimeters';
fig.Position = [5 5 20 18];  % [left bottom width height]

load(LQRCoupled);
frontMotor = out.inputSignals.signals.values(:,1);
backMotor = out.inputSignals.signals.values(:,2);
rightMotor = out.inputSignals.signals.values(:,3);
leftMotor = out.inputSignals.signals.values(:,4);
t = out.inputSignals.time;

subplot(4,1,1);
plot(t, frontMotor,'Color',cLQR,'LineWidth',1.5);
ylabel('Front Motor [V]')
ylim([-1 25]);
grid on;
hold on;
subplot(4,1,2);
plot(t, backMotor,'Color',cLQR,'LineWidth',1.5);
ylabel('Back Motor [V]')
ylim([-1 25]);
grid on;
hold on;
subplot(4,1,3);
plot(t, rightMotor,'Color',cLQR,'LineWidth',1.5);
ylabel('Right Motor [V]')
ylim([-1 25]);
grid on;
hold on;
subplot(4,1,4);
plot(t, leftMotor,'Color',cLQR,'LineWidth',1.5);
ylabel('Left Motor [V]')
xlabel('$t$ [s]')
ylim([-1 25]);
grid on;
hold on;

load(LQICoupled);
frontMotor = out.inputSignals.signals.values(:,1);
backMotor = out.inputSignals.signals.values(:,2);
rightMotor = out.inputSignals.signals.values(:,3);
leftMotor = out.inputSignals.signals.values(:,4);
t = out.inputSignals.time;

subplot(4,1,1);
plot(t, frontMotor,'Color',cLQI,'LineWidth',1.5);
ylabel('Front Motor [V]')
ylim([-1 25]);
grid on;
hold on;
subplot(4,1,2);
plot(t, backMotor,'Color',cLQI,'LineWidth',1.5);
ylabel('Back Motor [V]')
ylim([-1 25]);
grid on;
hold on;
subplot(4,1,3);
plot(t, rightMotor,'Color',cLQI,'LineWidth',1.5);
ylabel('Right Motor [V]')
ylim([-1 25]);
grid on;
hold on;
subplot(4,1,4);
plot(t, leftMotor,'Color',cLQI,'LineWidth',1.5);
ylabel('Left Motor [V]')
xlabel('$t$ [s]')
ylim([-1 25]);
grid on;
hold on;


load(MPCCoupled);
frontMotor = out.inputSignals.signals.values(:,1);
backMotor = out.inputSignals.signals.values(:,2);
rightMotor = out.inputSignals.signals.values(:,3);
leftMotor = out.inputSignals.signals.values(:,4);
t = out.inputSignals.time;

subplot(4,1,1);
plot(t, frontMotor,'Color',cMPC,'LineWidth',1.5);
ylabel('Front Motor [V]')
ylim([-1 25]);
legend({'$V_{f,LQR}$', '$V_{f,LQI}$', '$V_{f,MPC}$'})
grid on;
subplot(4,1,2);
plot(t, backMotor,'Color',cMPC,'LineWidth',1.5);
ylabel('Back Motor [V]')
ylim([-1 25]);
legend({'$V_{b,LQR}$', '$V_{b,LQI}$', '$V_{b,MPC}$'})
grid on;
subplot(4,1,3);
plot(t, rightMotor,'Color',cMPC,'LineWidth',1.5);
ylabel('Right Motor [V]')
ylim([-1 25]);
legend({'$V_{r,LQR}$', '$V_{r,LQI}$', '$V_{r,MPC}$'})
grid on;
subplot(4,1,4);
plot(t, leftMotor,'Color',cMPC,'LineWidth',1.5);
ylabel('Left Motor [V]')
xlabel('$t$ [s]')
ylim([-1 25]);
legend({'$V_{l,LQR}$', '$V_{l,LQI}$', '$V_{l,MPC}$'})
grid on;


%% Printing Performance Indices
load(['MPCnonlinearCoupledStep.mat']);
yawIAE = out.performanceIndices.signals.values(end,1)
pitchIAE = out.performanceIndices.signals.values(end,2)
rollIAE = out.performanceIndices.signals.values(end,3)
yawISE = out.performanceIndices.signals.values(end,4)
pitchISE = out.performanceIndices.signals.values(end,5)
rollISE = out.performanceIndices.signals.values(end,6)
yawITAE = out.performanceIndices.signals.values(end,7)
pitchITAE = out.performanceIndices.signals.values(end,8)
rollITAE = out.performanceIndices.signals.values(end,9)

fm = out.inputSignals.signals.values(:,1);
bm = out.inputSignals.signals.values(:,2);
rm = out.inputSignals.signals.values(:,3);
lm = out.inputSignals.signals.values(:,4);
t = out.inputSignals.time;

uRoll = rm-lm;
uPitch = fm-bm;
uYaw = rm + lm - fm - bm;

rollISCI = trapz(t, uRoll.^2)
pitchISCI = trapz(t, uPitch.^2)
yawISCI = trapz(t, uYaw.^2)