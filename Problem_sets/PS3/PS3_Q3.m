% PS3_Q3.m
% AEM 7500, Problem Set 3 - Problem 3
%
% Structural econometric estimation of the dynamic pollution abatement
% game: the transition matrix M, the empirical investment probabilities,
% the continuation value, and theta = (gamma1, gamma2, sigma), with
% bootstrapped standard errors.
% Outputs: TODO
% Requires: TODO
% Line numbers cited in the write-up for Problem 3 refer to the line
% numbers of this file.

%% Setup
% clear console
clearvars;
close all;
clc;

% load data and rebuild the panel
raw = readmatrix('AEM7500_PS3_data_fall2026.xlsx');
% TODO: call build_panel.m


%% Problem 3a: estimate the transition matrix M

% M_rc = Pr( Omega_k,t+1 = c | Omega_k,t = r, I_ikt = 0 )
% TODO: call trans_matrix.m
% TODO: report M in a table


%% Problem 3b: empirical investment probabilities

% TODO: call g_nonparam.m
% TODO: report the empirical investment probabilities in a table


%% Problem 3c: estimate V^c, g, and theta

% TODO: state the moment condition
% TODO: iterate between the continuation value and the investment
%       probability until convergence, then minimize over theta
% TODO: report V^c, g, and theta in tables


%% Problem 3d: bootstrap the standard errors

% TODO: set rng seed for reproducibility
% TODO: resample NEIGHBOURHOODS k with replacement, not individual rows,
%       since observations within a neighborhood are serially dependent
% TODO: re-estimate M, g, V^c, and theta in each replication
% TODO: take the standard deviation of the bootstrap estimates


%% Problem 3e: results table

% TODO: build and print the table of estimates and standard errors
