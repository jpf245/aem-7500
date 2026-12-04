function [Vc, g] = v_cont(theta, M, beta)
% V_CONT  Continuation value V^c(a_kt, s_kt; theta).
%
% The expected discounted payoff to a city that does not install at t.
% Because V^c appears on both sides of its own definition and inside the
% investment probability g, I solve for it as a fixed point, iterating on
% V^c = M(beta*V^c + sigma*g) until it stops moving. The exponential cost
% shock is nonnegative, so g is capped at one.
%
% Inputs:  theta = (gamma1, gamma2, sigma), M, beta
% Outputs: Vc and the model-predicted probability of investment g, 4x1
%
% Called by: gmm_obj.m, PS3_Q3.m

% a and s at each state
av = [0;0;1;1];
sv = [0;1;0;1];

% payoff pi0
pi0 = theta(1)*av + theta(2)*sv;

% initialize for iteration
Vc = zeros(4, 1);
dist = 1;

sigma = theta(3);

% while loop
while dist > 1e-10
    g = min(1, exp(-(beta*Vc - pi0)/sigma)); % predict g

    % update Vc
    Vc_new = M*(beta*Vc + sigma*g);

    % difference
    dist = max(abs(Vc_new - Vc));
    Vc = Vc_new; % update
end

end