clear; clc;

%% without disturbance
% data_FBLPD = load('data_FBLPD_no_ext_dist.mat');
% data_STA = load('data_STA_no_ext_dist.mat');
% data_RL = load('data_RL_no_ext_dist.mat');
%% with sinewave disturbance 
data_FBLPD = load('data_FBLPD_with_sine_dist.mat');
data_STA = load('data_STA_with_sine_dist.mat');
data_RL = load('data_RL_with_sine_dist.mat');
%% with step disturbance
% data_FBLPD = load('data_FBLPD_with_step_0_02Nm_dist.mat');
% data_STA = load('data_STA_with_step_0_02Nm_dist.mat');
% data_RL = load('data_RL_with_step_0_02Nm_dist_trained_for_rnd_step.mat');
%% with uniform random disturbance 
% data_FBLPD = load('data_FBLPD_with_uniform_rand_dist.mat');
% data_STA = load('data_STA_with_uniform_rand_dist.mat');
% data_RL = load('data_RL_with_uniform_rand_dist_trained_for_rnd_step.mat');

time_RL = data_RL.out.err_RL.Time;
time_STA = data_STA.out.err_STA.Time;
time_PD = data_FBLPD.out.err_FBLPD.Time;
err_RL = data_RL.out.err_RL.Data;
err_STA = data_STA.out.err_STA.Data;
err_PD = data_FBLPD.out.err_FBLPD.Data;


%% Calculation for RL
e_ss_rl = mean(err_RL(end-50:end));
e_rms_rl = sqrt(mean(err_RL.^2));
iae_rl = trapz(time_RL, abs(err_RL));
ise_rl = trapz(time_RL, err_RL.^2);
%% Calculation for STA
e_ss_sta = mean(err_STA(end-50:end));
e_rms_sta = sqrt(mean(err_STA.^2));
iae_sta = trapz(time_STA, abs(err_STA));
ise_sta = trapz(time_STA, err_STA.^2);

%% Calculation for PD
e_ss_pd = mean(err_PD(end-50:end));
e_rms_pd = sqrt(mean(err_PD.^2));
iae_pd = trapz(time_PD, abs(err_PD));
ise_pd = trapz(time_PD, err_PD.^2);

fprintf('Steady-state error for RL: %.4f\n', e_ss_rl);
fprintf('RMS for RL: %.4f\n', e_rms_rl);
fprintf('IAE for RL: %4f\n', iae_rl);
fprintf('ISE for RL: %.4f\n', ise_rl);
fprintf('\n\n');

fprintf('Steady-state error for STA: %.4f\n', e_ss_sta);
fprintf('RMS for STA: %.4f\n', e_rms_sta);
fprintf('IAE for STA: %4f\n', iae_sta);
fprintf('ISE for STA: %.4f\n', ise_sta);
fprintf('\n\n');

fprintf('Steady-state error for PD: %.4f\n', e_ss_pd);
fprintf('RMS for PD: %.4f\n', e_rms_pd);
fprintf('IAE for PD: %4f\n', iae_pd);
fprintf('ISE for PD: %.4f\n', ise_pd);
fprintf('\n\n');

max_e_ss = min(abs([e_ss_pd, e_ss_sta, e_ss_rl])); 
max_rms = min(abs([e_rms_pd, e_rms_sta, e_rms_rl]));
max_iae = min(abs([iae_pd, iae_sta, iae_rl]));
max_ise = min(abs([ise_pd, ise_sta, ise_rl]));


fprintf('Comparison DDPG vs PD\n')
fprintf('E_ss Improvement DDPG vs PD: %.4f\n', 100*((abs(e_ss_pd)-abs(e_ss_rl))/ abs(e_ss_pd)));
fprintf('RMS improvement DDPG vs PD: %.4f\n', 100*((abs(e_rms_pd)-abs(e_rms_rl))/ abs(e_rms_pd)));
fprintf('IAE improvement DDPG vs PD: %.4f\n', 100*((abs(iae_pd)-abs(iae_rl))/ abs(iae_pd)));
fprintf('ISE improvement DDPG vs PD: %.4f\n', 100*((abs(ise_pd)-abs(ise_rl))/ abs(ise_pd)));

fprintf('Comparison STA vs PD\n');
fprintf('E_ss Improvement STA vs PD: %.4f\n', 100*((abs(e_ss_pd)-abs(e_ss_sta))/ abs(e_ss_pd)));
fprintf('RMS improvement STA vs PD: %.4f\n', 100*((abs(e_rms_pd)-abs(e_rms_sta))/ abs(e_rms_pd)));
fprintf('IAE improvement STA vs PD: %.4f\n', 100*((abs(iae_pd)-abs(iae_sta))/ abs(iae_pd)));
fprintf('ISE improvement STA vs PD: %.4f\n', 100*((abs(ise_pd)-abs(ise_sta))/ abs(ise_pd)));

fprintf('Comparison DDPG vs STA\n')
fprintf('E_ss Improvement DDPG vs STA: %.4f\n', 100*((abs(e_ss_sta)-abs(e_ss_rl))/ abs(e_ss_sta)));
fprintf('RMS improvement DDPG vs STA: %.4f\n', 100*((abs(e_rms_sta)-abs(e_rms_rl))/ abs(e_rms_sta)));
fprintf('IAE improvement DDPG vs STA: %.4f\n', 100*((abs(iae_sta)-abs(iae_rl))/ abs(iae_sta)));
fprintf('ISE improvement DDPG vs STA: %.4f\n', 100*((abs(ise_sta)-abs(ise_rl))/ abs(ise_sta)));