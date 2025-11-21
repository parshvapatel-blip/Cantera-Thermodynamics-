% Set working fluid

W = Solution('liquidvapor.yaml', 'HFC-134a');

% Given

P4 = 120E+3;
x4 = 0.34;

T2 = 70 + 273.15;
P2 = 800E+3;

Work_in_comp = 450;         % in W

% Set state at 1

P1 = P4;
setState_Psat(W, [P1, 1]);

h1 = enthalpy_mass(W);

% Set state at 2


set(W, 'T', T2, 'P', P2);
h2 = enthalpy_mass(W);


% Set state at 4

setState_Psat(W, [P4, x4]);

h4 = enthalpy_mass(W);

m_dot = Work_in_comp/(h2 - h1)
COP = (h1 - h4)/(h2 -h1)
