
LQR = 'LQRnonlinearCoupledStep.mat';
LQI = 'LQInonlinearCoupledStep.mat';
MPC = 'MPCnonlinearCoupledStep.mat';

% Define colors (Paul Tol colorblind-safe palette)
cRef = [0    0.45 0.70];  % Blue
cMPC = [0.80 0.20 0.60];  % Mangenta
cLQR = [0.85 0.33 0.10];  % Orange
cLQI = [0.47 0.67 0.19];  % Green

%% Plot Control Signals for Inner-Loop

fig = figure(1);
fig.Units = 'centimeters';
fig.Position = [5 5 20 18];  % [left bottom width height]

subplot(4,1,1);
load(LQR);
vf = out.inputSignals.signals.values(:,1);
t = out.inputSignals.time;
plot(t, vf, 'Color', cLQR, 'LineWidth', 1.5);
hold on;
load(LQI);
vf = out.inputSignals.signals.values(:,1);
t = out.inputSignals.time;
plot(t, vf, 'Color', cLQI, 'LineWidth', 1.5);
hold on;
load(MPC);
vf = out.inputSignals.signals.values(:,1);
t = out.inputSignals.time;
plot(t, vf, 'Color', cMPC, 'LineWidth', 1.5);
grid on;
ylim([-1 25]);
ylabel('Front Motor [V]');
legend({'$V_{f,LQR}$','$V_{f,LQI}$','$V_{f,MPC}$'})

subplot(4,1,2);
load(LQR);
vb = out.inputSignals.signals.values(:,2);
t = out.inputSignals.time;
plot(t, vb, 'Color', cLQR, 'LineWidth', 1.5);
hold on;
load(LQI);
vb = out.inputSignals.signals.values(:,2);
t = out.inputSignals.time;
plot(t, vb, 'Color', cLQI, 'LineWidth', 1.5);
hold on;
load(MPC);
vb = out.inputSignals.signals.values(:,2);
t = out.inputSignals.time;
plot(t, vb, 'Color', cMPC, 'LineWidth', 1.5);
grid on;
ylim([-1 25]);
ylabel('Bck Motor [V]');
legend({'$V_{b,LQR}$','$V_{b,LQI}$','$V_{b,MPC}$'})

subplot(4,1,3);
load(LQR);
vr = out.inputSignals.signals.values(:,3);
t = out.inputSignals.time;
plot(t, vr, 'Color', cLQR, 'LineWidth', 1.5);
hold on;
load(LQI);
vr = out.inputSignals.signals.values(:,3);
t = out.inputSignals.time;
plot(t, vr, 'Color', cLQI, 'LineWidth', 1.5);
hold on;
load(MPC);
vr = out.inputSignals.signals.values(:,3);
t = out.inputSignals.time;
plot(t, vr, 'Color', cMPC, 'LineWidth', 1.5);
grid on;
ylim([-1 25]);
ylabel('Right Motor [V]');
legend({'$V_{r,LQR}$','$V_{r,LQI}$','$V_{r,MPC}$'})

subplot(4,1,4);
load(LQR);
vl = out.inputSignals.signals.values(:,4);
t = out.inputSignals.time;
plot(t, vl, 'Color', cLQR, 'LineWidth', 1.5);
hold on;
load(LQI);
vl = out.inputSignals.signals.values(:,4);
t = out.inputSignals.time;
plot(t, vl, 'Color', cLQI, 'LineWidth', 1.5);
hold on;
load(MPC);
vl = out.inputSignals.signals.values(:,4);
t = out.inputSignals.time;
plot(t, vl, 'Color', cMPC, 'LineWidth', 1.5);
grid on;
ylim([-1 25]);
ylabel('Left Motor [V]');
xlabel('$t$ [s]');
legend({'$V_{l,LQR}$','$V_{l,LQI}$','$V_{l,MPC}$'})


