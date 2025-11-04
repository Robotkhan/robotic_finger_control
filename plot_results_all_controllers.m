clear; clc;

%% plot without disturbance
% data_FBLPD = load('data_FBLPD_no_ext_dist.mat');
% data_STA = load('data_STA_no_ext_dist.mat');
% data_RL = load('data_RL_no_ext_dist.mat');
%% plot with sinewave disturbance 
data_FBLPD = load('data_FBLPD_with_sine_dist.mat');
data_STA = load('data_STA_with_sine_dist.mat');
data_RL = load('data_RL_with_sine_dist.mat');
%% plot with step disturbance
% data_FBLPD = load('data_FBLPD_with_step_0_02Nm_dist.mat');
% data_STA = load('data_STA_with_step_0_02Nm_dist.mat');
% data_RL = load('data_RL_with_step_0_02Nm_dist_trained_for_rnd_step.mat');
%% plot with uniform random disturbance 
% data_FBLPD = load('data_FBLPD_with_uniform_rand_dist.mat');
% data_STA = load('data_STA_with_uniform_rand_dist.mat');
% data_RL = load('data_RL_with_uniform_rand_dist_trained_for_rnd_step.mat');

time_FBLD = data_FBLPD.out.Tension_FBLPD.Time;
time_STA = data_STA.out.Tension_STA.Time;
time_RL = data_RL.out.Tension_RL.Time;
Tension_RL = data_RL.out.Tension_RL.Data;
Tension_STA = data_STA.out.Tension_STA.Data;
Tension_FBLPD = data_FBLPD.out.Tension_FBLPD.Data;

torque_RL = data_RL.out.torque_RL.Data;
torque_STA = data_STA.out.torque_STA.Data;
torque_FBLPD = data_FBLPD.out.torque_FBL_PD.Data;

q_RL = squeeze(data_RL.out.q_RL.Data);
q_STA = squeeze(data_STA.out.q_STA.Data);
q_FBLPD = squeeze(data_FBLPD.out.q_FBL_PD.Data);
qref_STA = data_STA.out.qd_STA.Data;

x_RL = data_RL.out.X_RL.Data;
y_RL = data_RL.out.Y_RL.Data;

x_STA = data_STA.out.X_STA.Data;
y_STA = data_STA.out.Y_STA.Data;

x_FBLPD = data_FBLPD.out.X_FBLPD.Data;
y_FBLPD = data_FBLPD.out.Y_FBLPD.Data;

%% plot tensions
plot_tensions(time_RL, [Tension_RL(:,1) Tension_RL(:, 2) Tension_RL(:,3)], ...
    time_STA, [Tension_STA(:,1) Tension_STA(:,2) Tension_STA(:,3)], ...
    time_FBLD, [Tension_FBLPD(:,1) Tension_FBLPD(:,2) Tension_FBLPD(:,3)])

%% plot torques
plot_torques(time_RL, [torque_RL(:,1) torque_RL(:,2) torque_RL(:,3)], time_STA, [torque_STA(:, 1) torque_STA(:, 2) torque_STA(:, 3)], ...
    time_FBLD, [torque_FBLPD(:, 1) torque_FBLPD(:, 2) torque_FBLPD(:, 3)], time_RL, torque_RL(:, 1), time_STA, torque_STA(:, 1), ...
    time_FBLD, torque_FBLPD(:, 1))

%% plot q1 for all controllers
plot_reference_trajectory(time_STA, [qref_STA q_STA(1, :)'], time_RL, q_RL(1,:)', time_FBLD, q_FBLPD(1,:)', [q_STA(1,:)' qref_STA])

%% plot XY-graphs
plot_XY(x_RL, y_RL, x_STA, y_STA, x_FBLPD, y_FBLPD)