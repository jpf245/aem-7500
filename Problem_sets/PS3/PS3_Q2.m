% PS3_Q2.m
% AEM 7500, Problem Set 3 - Problem 2
%
% Construction of the panel data set for the dynamic pollution abatement
% game: the installation decision I_ikt, the number of cities already
% installed a_kt, and the state variables Omega_kt.
% Outputs: tables for Q2a, 2b
% Requires: AEM7500_PS3_data_fall2026.xlsx, build_panel.m
% Line numbers cited in the write-up for Problem 2 refer to the line
% numbers of this file.

%% Setup
clearvars;
close all;
clc;

% load data from AEM7500_PS3_data_fall2026.xlsx
raw = readmatrix('AEM7500_PS3_data_fall2026.xlsx');

%% Problem 2a: construct I_ikt
panel = build_panel(raw);

nk = 21;  nt = 16;
kk = repmat(1:nk, nt, 1);        % t x k, neighborhood label
tt = repmat((0:nt-1)', 1, nk);   % t x k, period label

res2a = table(kk(:), tt(:), panel.IA(:), panel.IB(:), ...
    'VariableNames', {'k','t','I_A','I_B'});

%% Problem 2b: construct a_kt and drop exited neighborhoods

% a_kt is built in build_panel.m
res2b = table(kk(:), tt(:), panel.a(:), ...
    'VariableNames', {'k','t','a'});
res2b = res2b(panel.keep(:), :);