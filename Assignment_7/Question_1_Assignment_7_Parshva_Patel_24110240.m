% Question 1

T1 = 27 + 273.15;
T3 = 727 + 273.15;

P2 = 2000E+3;
P3 = P2;
P1 = 100E+3;
P4 = P1;

% Set working fluid

W = Solution('air.yaml', 'air');

% Set state at 1

set(W, 'T', T1, 'P', P1);

h1 = enthalpy_mass(W);
s1 = entropy_mass(W);

% Set state at 2:

s2 = s1;

setState_SP(W, [s2, P2]);

h2 = enthalpy_mass(W);

% Set state at 3:

set(W, 'T', T3, 'P', P3);

h3 = enthalpy_mass(W);
s3 = entropy_mass(W);

% Set state at 4:

s4 = s3;

setState_SP(W, [s4, P4]);

h4 = enthalpy_mass(W);

W_turbine_pm = h3 - h4;
W_Cmpressor_pm = h1 - h2;

W_net_pm = W_turbine_pm + W_Cmpressor_pm 

Q_in = h3 - h2;

eta = W_net_pm / Q_in

