% 3 DOF HOVER Control Lab: 
% 
% SETUP_LAB_HOVER sets the model parameters.
%
% Copyright (C) 2010 Quanser Consulting Inc.
% Quanser Consulting Inc.
%

%% Amplifier Configuration
% Amplifier gain used for yaw and pitch axes.
K_AMP = 3;
% Amplifier Maximum Output Voltage (V)
VMAX_AMP = 24;
% Digital-to-Analog Maximum Voltage (V): set to 10 for Q4/Q8 cards
VMAX_DAC = 10;
%
%% Filter and Rate Limiter Settings
% Specifications of a second-order low-pass filter
wcf = 2 * pi * 20; % filter cutting frequency
zetaf = 0.6;        % filter damping ratio
%
% Maximum Rate of Desired Position (rad/s)
CMD_RATE_LIMIT = 60 * pi/180; % 60 deg/s converted to rad/s

%% Set the model parameters of the 3DOF HOVER.
% These parameters are used for model representation and controller design.
% Gravitational Constant (m/s^2)
g = 9.81;
% Motor Armature Resistance (Ohm)
Rm = 0.83;
% Motor Current-Torque Constant (N.m/A)
Kt_m = 0.0182;
% Motor Rotor Moment of Inertia (kg.m^2)
Jm = 1.91e-6;
% Moving Mass of the Hover system (kg)
m_hover = 2.85;
% Mass of each Propeller Section = motor + shield + propeller + body (kg)
m_prop = m_hover / 4;
% Distance between Pivot to each Motor (m)
L = 7.75*0.0254;
% Propeller Force-Thrust Constant found Experimentally (N/V)
Kf = 0.1188;
% Propeller Torque-Thrust Constant found Experimentally (N-m/V)
Kt = 0.0036;
% note: front/back motor are counter-clockwise (negative torque) and 
% left/right motor are clockwise (positive torque).
% 
% Equivalent Moment of Inertia of each Propeller Section (kg.m^2)
Jeq_prop = Jm + m_prop*L^2;
% Equivalent Moment of Inertia about each Axis (kg.m^2)
Jp = 2*Jeq_prop;
Jy = 4*Jeq_prop;
Jr = 2*Jeq_prop;
%
% Pitch and Yaw Axis Encoder Resolution (rad/count)
K_EC_Y = -2 * pi / ( 8 * 1024 );
K_EC_P = 2 * pi / ( 8 * 1024 );
K_EC_R = 2 * pi / ( 8 * 1024 );
% Bias voltage applied to motors (V)
V_bias = 4.0;

%Geometry files:
geomFolder = fullfile(pwd, 'geometry');
addpath(geomFolder);

% Simplified Motor Dynamics
tau_m = (Jm * Rm) / Kt_m^2;


%% State-space compact representation:
A = zeros(6,6);
B=zeros(6,4);
C=eye(3,6);
D=zeros(3,4);

A(1,4) = 1;
A(2,5) = 1;
A(3,6) = 1;

B(4,1) = -Kt/Jy;
B(4,2) = -Kt/Jy;
B(4,3) = Kt/Jy;
B(4,4) = Kt/Jy;
B(5,1) = L*Kf/Jp;
B(5,2) = -L*Kf/Jp;
B(6,3) = L*Kf/Jr;
B(6,4) = -L*Kf/Jr;

linsys = ss(A,B,C,D);


%% LQR Controller
Q = zeros(6,6);
R = 0.01*eye(4,4);

Q(1,1) = 620;
Q(2,2) = 400;
Q(3,3) = 400;
Q(4,4) = 7;
Q(5,5) = 10;
Q(6,6) = 10;

K = lqr(A,B,Q,R,0);

%% LQI Controller
Qi = eye(9);
Qi(1,1) = Q(1,1);
Qi(2,2) = Q(2,2);
Qi(3,3) = Q(3,3);
Qi(4,4) = Q(4,4);
Qi(5,5) = Q(5,5);
Qi(6,6) = Q(6,6);
Qi(7,7) = 0.75;
Qi(8,8) = 4;
Qi(9,9) = 4;

Ki = lqi(linsys,Qi,R,0);

%% MPC-Object

Ts = 0.02;

% Discretize plant
linsysd = c2d(linsys, Ts, 'zoh');

% Horizons
p = 70;   % prediction horizon
m = 5;    % control horizon

% Define MPC object
mpc_obj = mpc(linsysd, Ts, p, m);

% Operating Point
mpc_obj.Model.Nominal.U = [V_bias; V_bias; V_bias; V_bias];
mpc_obj.Model.Nominal.X = zeros(6,1);
mpc_obj.Model.Nominal.Y = [0; 0; 0];
mpc_obj.Model.Nominal.DX = zeros(6,1);

% Output weights  [yaw, pitch, roll]
mpc_obj.Weights.OutputVariables = [5.0, 7.0, 7.0];
mpc_obj.Weights.ManipulatedVariables = [0.01, 0.01, 0.01, 0.01];
mpc_obj.Weights.ManipulatedVariablesRate = [0.05, 0.05, 0.05, 0.05];

% Hard constraints
for i = 1:4
    mpc_obj.MV(i).Min = 0;
    mpc_obj.MV(i).Max = 24;
end

% Soft output constraints
for i = 1:3
    mpc_obj.OV(i).Min = -5*pi/24;    % -37.5 deg
    mpc_obj.OV(i).Max = 5*pi/24;    %  37.5 deg
    mpc_obj.OV(i).MinECR = 1;
    mpc_obj.OV(i).MaxECR = 1;
end

setEstimator(mpc_obj, 'custom');