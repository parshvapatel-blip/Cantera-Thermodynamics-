
% Set working fluid:

W = Solution('liquidvapor.yaml', 'water');

% Given:

P5 = 4E+6;
T5 = 700 + 273.15;

P6 = 20E+3;

P4 = P5;
P3 = P4;
P2 = P3;

P1 = P6;

m_dot = 50;

% Set state at 5:

set(W, 'T', T5, 'P', P5);

s5 = entropy_mass(W);
h5 = enthalpy_mass(W);

% Set state at 6:

s6 = s5;

setState_SP(W, [s6, P6]);

h6 = enthalpy_mass(W);

% Set state at 1:

setState_Psat(W, [P1, 0]);

v1 = 1/density(W);


power_turbine = m_dot*(h5 - h6)
power_compressor = m_dot*v1*(P2 - P1)




