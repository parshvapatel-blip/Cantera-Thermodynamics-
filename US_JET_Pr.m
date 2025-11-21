clc; clear all;

a = Solution('air.yaml', 'air');

% Given
P1 = 80E+3;
T1 = 253;

Q_dot_supplied = 30E+6;

pr = 4;

P2 = pr*P1;

P3 = P2;
P4 = P1;

V_in = 180;
AC = 0.8;

eta_com = 0.9;
eta_tur = 0.9;

% Set to state 1:

set(a, 'T', T1, 'P', P1);

s1 = entropy_mass(a);
h1 = enthalpy_mass(a);
m_dot = AC*V_in*density(a)

s2s = s1;

% Set at state 2 isentropic

setState_SP(a, [s2s, P2]);

h2s = enthalpy_mass(a);

h2 = ((h2s-h1)/eta_com) + h1;

% Set at state 2:

setState_HP(a, [h2, P2]);

T2 = temperature(a);

h3 = (Q_dot_supplied/m_dot) + h2;

P_in_comp = m_dot*(h2 - h1)

% Set at state 3:

setState_HP(a, [h3, P3]);
T3 = temperature(a);
s3 = entropy_mass(a);

% Set at state 3 isentropic

s4s = s3;

setState_SP(a, [s4s, P4]);

h4s = enthalpy_mass(a);

h4 = h3 - ((h3 - h4s)*eta_tur);

% Set at state 4:

setState_HP(a, [h4, P4]);
T4 = temperature(a);

P_out_tur = m_dot*(h3 - h4)

Tmax = T3 - 273.15
Power = m_dot*(h3 + h1 - h2 - h4)
