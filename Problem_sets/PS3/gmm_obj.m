function Q = gmm_obj(theta, M, gbar, n, beta)
% GMM_OBJ  GMM criterion function (Problem 3).
%
% Forms the sample moment vector from the difference between the
% empirical investment probabilities and the probabilities the model
% predicts at theta, and returns the weighted sum of squares.
%
% The model is homogeneous of degree one in (gamma1, gamma2, sigma), so
% only the ratios to sigma are identified. I therefore normalize
% sigma = 1 and estimate theta = (gamma1, gamma2) in units of sigma.
%
% Inputs:  theta (2x1), M, gbar, n, beta
% Outputs: Q, the value of the GMM criterion at theta
%
% Called by: PS3_Q3.m

% model-predicted investment probabilities, with sigma normalized to 1
[~, g] = v_cont([theta(:); 1], M, beta);

% moment function weighted by # of decisions in each state
psi = (g - gbar) .* n;

% criterion
Q = psi' * psi;

end
