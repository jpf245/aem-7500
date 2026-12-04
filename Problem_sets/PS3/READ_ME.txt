AEM 7500 - PROBLEM SET 3
Josephine Freis
READ_ME

--------------------------------------------------------------------------
CONTENTS
--------------------------------------------------------------------------

Freis_Josephine_PS3_answers.pdf   Write-up: all answers, equations,
                                         tables, and figures.

PS3_Q2.m    Problem 2 - Construction of the panel data set.
PS3_Q3.m    Problem 3 - Structural econometric estimation, with
                        bootstrapped standard errors.

build_panel.m   Function. Builds the estimation panel from the raw data.
trans_matrix.m  Function. Estimates the state transition matrix.
g_nonparam.m    Function. Estimates the empirical investment
                probabilities.
v_cont.m        Function. Solves the continuation value as a fixed point.
gmm_obj.m       Function. Evaluates the GMM criterion at a candidate
                parameter vector.

AEM7500_PS3_data_fall2026.xlsx   Data file. 21 neighborhoods observed
                over 16 periods, 336 rows. Columns are k, t, the state
                of the economy, a dummy for whether city A installed
                before t, and a dummy for whether city B installed
                before t.

READ_ME.txt This file.

--------------------------------------------------------------------------
HOW TO RUN
--------------------------------------------------------------------------

Put all of the files above in one folder, make that folder the MATLAB
current folder, and run PS3_Q2.m and then PS3_Q3.m. Each script clears
the workspace, loads the data file, and rebuilds the panel, so they can
be run in either order and independently of one another. The two scripts
call the five function files, which are not run on their own.

Making the folder current matters: the function names gmm_obj.m and
build_panel.m are also used in my Problem Set 2 folder, and if that
folder comes earlier on the MATLAB path its versions will be called
instead and the scripts will fail.

PS3_Q3.m takes roughly a minute to run, almost all of it in the
bootstrap in Problem 3d.

--------------------------------------------------------------------------
WHAT EACH PROGRAM DOES
--------------------------------------------------------------------------

PS3_Q2.m  (Problem 2, parts a and b)
    Loads the data, calls build_panel.m, and assembles the two long
    tables reported in the write-up: res2a, the installation decisions
    I_Akt and I_Bkt in every neighborhood-period, and res2b, the number
    of cities a_kt that have already installed, restricted to the
    neighborhood-periods in which at least one city still has a decision
    to make.

PS3_Q3.m  (Problem 3, parts a through e)
    Loads the data and rebuilds the panel, then: estimates the
    transition matrix M and reports it as res3a; estimates the empirical
    investment probabilities and reports them as res3b; estimates theta
    by GMM and reports the continuation value, the model-predicted and
    empirical investment probabilities, and the parameters as res3c_Vc,
    res3c_g, and res3c_th; bootstraps the standard errors; and reports
    the estimates with their standard errors as res3d.

build_panel.m
    Takes the first difference of each city's "installed before t"
    dummy, so that the installation decision I_ikt equals one in the
    period in which the dummy flips. Codes I_ikt as -99 in the periods
    in which the city has already installed and in the last period,
    where the following year is not observed and so no decision can be
    recovered. Forms a_kt as the sum of the two dummies and flags the
    neighborhood-periods in which at least one city still has a decision
    to make. Returns everything as a structure of 16 x 21 matrices.

trans_matrix.m
    Collapses the state pair (a_kt, s_kt) into a single index running
    from 1 to 4, pairs each period's state with the following period's,
    keeps only the observations in which the city had a decision and
    chose not to install, pools cities A and B, and counts the
    transitions into a 4 x 4 matrix whose rows are normalized to sum to
    one.

g_nonparam.m
    Counts, within each of the four states, the number of cities that
    had an installation decision to make and the number that installed,
    pooling cities A and B, and returns the ratio of the two. Also
    returns the number of decisions in each state, which weights the
    moment function in gmm_obj.m.

v_cont.m
    Solves the continuation value as a fixed point. Starting from
    V^c = 0, it computes the implied probability of investment
    g = min{1, exp(-(beta*V^c - pi_0)/sigma)}, updates
    V^c = M(beta*V^c + sigma*g), and repeats until the largest change in
    V^c falls below 1e-10. Returns both V^c and g.

gmm_obj.m
    Calls v_cont.m at a candidate theta, forms the moment function as
    the difference between the model-predicted and empirical investment
    probabilities weighted by the number of decisions in each state, and
    returns the sum of squared moments under an identity weight matrix.

--------------------------------------------------------------------------
SCALE NORMALIZATION
--------------------------------------------------------------------------

The model is homogeneous of degree one in (gamma1, gamma2, sigma):
scaling all three by the same constant leaves the probability of
investment unchanged, so the scale is not identified. I therefore
normalize sigma = 1 and estimate gamma1 and gamma2 in units of the mean
cost shock. gmm_obj.m takes a 2 x 1 theta and appends the normalized
sigma before calling v_cont.m, which still takes the full 3 x 1 vector.

--------------------------------------------------------------------------
PROBLEMS WITHOUT CODE
--------------------------------------------------------------------------

Problems 1, 2c, 4, and 5 are written answers with no associated code.
They appear in the write-up only. The same is true of the interpretations
in Problems 3e, 3f, and 3g, although the tables those interpretations
refer to are produced by the code.

--------------------------------------------------------------------------
LINE NUMBER REFERENCES
--------------------------------------------------------------------------

The write-up explains each block of code by referring to specific line
numbers. Those line numbers refer to the file named in the sentence in
which they appear. Where a sentence refers to one of the function files,
the line numbers are those of that function file and not of the numbered
file that calls it.

--------------------------------------------------------------------------
REQUIREMENTS
--------------------------------------------------------------------------

MATLAB R2019b or later, for readmatrix and for implicit expansion in the
row normalization of the transition matrix. No toolboxes are required.

The bootstrap in Problem 3d uses rng(1), so the standard errors in the
write-up are reproducible. It resamples whole neighborhoods with
replacement rather than individual neighborhood-periods, since
observations within a neighborhood are serially dependent, and it draws
them with rand and ceil rather than with a canned resampling routine. A
resample that leaves one of the four states unobserved makes the
transition matrix and the empirical investment probabilities undefined
at that state, so such resamples are discarded and redrawn.
