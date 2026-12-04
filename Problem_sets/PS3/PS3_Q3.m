% PS3_Q3.m
% AEM 7500, Problem Set 3 - Problem 3
%
% Structural econometric estimation of the dynamic pollution abatement
% game: the transition matrix M, the empirical investment probabilities,
% the continuation value, and theta = (gamma1, gamma2, sigma), with
% bootstrapped standard errors.
% Outputs: res3a, ...
% Requires: build_panel.m, trans_matrix.m
% Line numbers cited in the write-up for Problem 3 refer to the line
% numbers of this file.

%% Setup
clearvars;
close all;
clc;

% load data and rebuild the panel
raw = readmatrix('AEM7500_PS3_data_fall2026.xlsx');
% call build_panel.m
panel = build_panel(raw);

%% Problem 3a: estimate the transition matrix M
% M_rc = Pr( Omega_k,t+1 = c | Omega_k,t = r, I_ikt = 0 )
% call trans_matrix.m
M = trans_matrix (panel);

% report M in table
labs = {'a0_s0','a0_s1','a1_s0','a1_s1'};
res3a = array2table(M, 'VariableNames', labs, 'RowNames', labs);

%% Problem 3b: empirical investment probabilities
% call g_nonparam.m
[gbar, n] = g_nonparam(panel);

% report gbar in table
res3b = array2table(gbar, 'VariableNames', {'gbar'}, 'RowNames', labs);

%% Problem 3c: estimate V^c, g, and theta
beta = 0.95;

% objective as a fn of theta
f = @(th) gmm_obj(th, M, gbar, n, beta);

% minimize
theta0 = [0; 0];
opts = optimset('Display','off','MaxFunEvals',1e4,'MaxIter',1e4);
[theta_hat, fval, exitflag] = fminsearch(f, theta0, opts);

% Vc and g
[Vc_hat, g_hat] = v_cont([theta_hat; 1], M, beta);

% tables
res3c_Vc = array2table(Vc_hat, 'VariableNames', {'Vc'}, 'RowNames', labs);
res3c_g = array2table([g_hat, gbar], ...
    'VariableNames', {'g_model','g_empirical'}, 'RowNames', labs);
res3c_th = array2table([theta_hat; 1], ...
    'VariableNames', {'estimate'}, ...
    'RowNames', {'gamma1','gamma2','sigma'});

%% Problem 3d: bootstrap the standard errors
rng(1);
n_b = 200; % # replications
nk  = 21; % # nbhds
theta_bt = nan(2, n_b); % initliaze

for b = 1:n_b

    valid = false;
    while ~valid

        % resample neighborhoods with replacement
        ii = ceil(nk * rand(nk, 1));

        panel_bt      = panel;
        panel_bt.a    = panel.a(:, ii);
        panel_bt.s    = panel.s(:, ii);
        panel_bt.IA   = panel.IA(:, ii);
        panel_bt.IB   = panel.IB(:, ii);
        panel_bt.keep = panel.keep(:, ii);

        % reestimate first stage
        M_bt = trans_matrix(panel_bt);
        [gbar_bt, n_bt] = g_nonparam(panel_bt);

        % reject resamples that leave a state with no observations
        valid = ~any(isnan(M_bt(:))) && ~any(isnan(gbar_bt));

    end

    % reestimate theta
    f_bt = @(th) gmm_obj(th, M_bt, gbar_bt, n_bt, beta);
    theta_bt(:, b) = fminsearch(f_bt, theta0, opts);

end

% bootstrap SEs
se_theta = std(theta_bt, 0, 2);

% results table
res3d = array2table([theta_hat, se_theta], ...
    'VariableNames', {'estimate','se'}, ...
    'RowNames', {'gamma1','gamma2'});
