function [gbar, denom] = g_nonparam(panel)
% G_NONPARAM  Empirical investment probabilities.
%
% Estimates gbar(a_kt, s_kt), the probability that a city installs
% pollution abatement equipment, by empirical frequency within each
% state, nonparametrically.
%
% Inputs:  panel
% Outputs: gbar and # possible decisions (denom)
%
% Called by: PS3_Q3.m

% collapse states to indices
idx = 2*panel.a + panel.s + 1;

% denominator and numerator of gbar
allA = (panel.IA ~= -99); % # obs where A had decision to make
instA = (panel.IA == 1); % obs where A actually installed
allB = (panel.IB ~= -99); % same for B
instB = (panel.IB == 1);

num = accumarray([idx(instA); idx(instB)], 1, [4 1]);
denom = accumarray([idx(allA); idx(allB)], 1, [4 1]);

% construct gbar
gbar = num ./ denom;

end
