function M = trans_matrix(panel)
% TRANS_MATRIX  Estimate the state transition matrix.
%
% Estimates M_rc = Pr( Omega_k,t+1 = c | Omega_k,t = r, I_ikt = 0 ) by
% empirical frequency over the observed state transitions, conditioning
% on no installation taking place.
%
% Inputs:  panel from build_panel.m
% Outputs: transition matrix M
%
% Called by: PS3_Q3.m

% collapse states to indices
idx = 2*panel.a + panel.s + 1;

% rows and columns for m
r = idx(1:panel.nt-1, :);
c = idx(2:panel.nt, :);

% get usable rows
useA = (panel.IA(1:panel.nt-1,:) == 0);
useB = (panel.IB(1:panel.nt-1, :) == 0);

% stack kept entries for A and B
rr = [r(useA); r(useB)];
cc = [c(useA); c(useB)];

% count pairs in each square
N = accumarray([rr cc], 1, [4 4]);
% turn into probabilities
M = N./ sum(N,2);

end
