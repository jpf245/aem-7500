% PS3_Q2.m
% AEM 7500, Problem Set 3 - Problem 2
%
% Construction of the panel data set for the dynamic pollution abatement
% game: the installation decision I_ikt, the number of cities already
% installed a_kt, and the state variables Omega_kt.
% Outputs: TODO
% Requires: AEM7500_PS3_data_fall2026.xlsx, build_panel.m
% Line numbers cited in the write-up for Problem 2 refer to the line
% numbers of this file.

%% Setup
% clear console
clearvars;
close all;
clc;

% load data from AEM7500_PS3_data_fall2026.xlsx
% columns: k, t, s (state of economy), A installed before t, B installed before t
raw = readmatrix('AEM7500_PS3_data_fall2026.xlsx');


%% Problem 2a: construct I_ikt

% TODO: call build_panel.m
% TODO: code as missing (-99) where the city has already installed,
%       and in the last period of each neighborhood
% TODO: report I_ikt for all i, k, t in a table


%% Problem 2b: construct a_kt and drop exited neighborhoods

% TODO: form a_kt, the number of cities in neighborhood k that have
%       installed before t
% TODO: drop neighborhood-periods once both cities have installed
% TODO: report a_kt for all i, k, t remaining in a table


%% Problem 2c: state variables

% No code. Written answer in the write-up: what Omega_kt is and which
% tuples of state variables are possible.
