function Vc = v_cont(varargin)
% V_CONT  Continuation value V^c(a_kt, s_kt; theta).
%
% The expected discounted payoff to a city that does not install at t,
% given the state, the transition matrix, and the other city's
% investment probability. Under the assumption that the private cost
% shock is exponentially distributed, this has a closed form.
%
% Inputs:  TODO
% Outputs: TODO
%
% Called by: gmm_obj.m, PS3_Q3.m

% a and s at each state
av = [0;0;1;1];
sv = [0;1;0;1];

% payoff pi0
pi0 = theta(1)av + theta(2)sv;

% initialize for iteration
Vc = zeros(4, 1);

% while loop

sigma = theta(3);
g = min(1, exp(-beta*Vc - pi0)/sigma)); % predict g

% update Vc
Vc_new = M(beta*Vc) + sigma*g);

% difference
diff = max(abs(Vc_new - Vc));
Vc = Vc_new;




% TODO
Vc = [];

end
