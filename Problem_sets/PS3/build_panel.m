function panel = build_panel(raw)
% BUILD_PANEL  Construct the estimation panel from the raw data.
%
% Forms the installation decision I_ikt from the "installed before t"
% dummies, forms a_kt as the number of cities in neighborhood k that have
% installed before t, codes decisions as missing where the city has
% already installed and in the last period, and drops neighborhood-periods
% once both cities have installed.
%
% Inputs:  raw = matrix from data file
% Outputs: panel structure with IA, IB (-99 where no decision is
%   relevant), a, s, keep, and the panel dimensions nt and nk
% Called by: PS3_Q2.m, PS3_Q3.m

nk = 21;   % neighborhoods
nt = 16;   % periods

% installed before t dummies
DA = reshape(raw(:,4), nt, nk);     % t x k
DB = reshape(raw(:,5), nt, nk);

% decision happens in the period the dummy flips
% last period is unknown
IA = [diff(DA); -99*ones(1,nk)];
IB = [diff(DB); -99*ones(1,nk)];

% no decisions after first installation
IA(DA==1) = -99;
IB(DB==1) = -99;

% states
S = reshape(raw(:,3), nt, nk);     % t x k
% a_kt = # of cities in k that have installed before t
a = DA + DB;

% drop once both cities have installed
keep = (a < 2);

% outputs for Q2 and Q3
panel.IA   = IA;
panel.IB   = IB;
panel.a    = a;
panel.s    = S;
panel.keep = keep;
panel.nt   = nt;
panel.nk   = nk;

end