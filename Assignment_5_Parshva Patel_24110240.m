% Question 2

% step 1: Create an object water entring 

w1_1 = Solution('liquidvapor.yaml', 'water');
% Set properties of this water 
T1_1 = 60 +273.15; % temprature set
X1_1 = 0; % quality set

setState_Tsat(w1_1, [T1_1,X1_1]);    % setting properties for the object
h1_1 = enthalpy_mass(w1_1);

% step 2; create an object water leaving 
w1_2 = Solution('liquidvapor.yaml', 'water');
%ser properties of this water
T1_2 = 40 + 273.15;
X1_2 = 0;

setState_Tsat(w1_2, [T1_2,X1_2]);    % setting properties for the objectX
h1_2 = enthalpy_mass(w1_2);

Change_1_h = (h1_2 - h1_1)*0.065;

% step 3: Create an object R-134a entring 

w1_3 = Solution('liquidvapor.yaml', 'HFC-134a');
% Set properties of this water 
T1_3 = 12 +273.15; % temprature set
X1_3 = 0.15; % quality set

setState_Tsat(w1_3, [T1_3,X1_3]);    % setting properties for the object
h1_3 = enthalpy_mass(w1_3);

% step 4; create an object R-134a leaving 
w1_4 = Solution('liquidvapor.yaml', 'HFC-134a');
%ser properties of this water
T1_4 = 12 + 273.15;
X1_4 = 1;

setState_Tsat(w1_4, [T1_4,X1_4]);    % setting properties for the objectX
h1_4 = enthalpy_mass(w1_4);

Change_1_h1 = (h1_3 - h1_4);
m_dot_ref = Change_1_h/Change_1_h1;

% Step5: Compressor power input
W_dot_comp = 1.6e3;  
w_comp_specific = W_dot_comp / m_dot_ref; % specific compressor work

h1_6 = h1_3;
h1_5 = h1_4 + w_comp_specific;

% Step7: Rate of heat supplied to the space
Q_dot_cond = m_dot_ref * (h1_5 - h1_6);

% Step8: Coefficient of Performance (COP)

COP = Q_dot_cond / W_dot_comp;

% Step9: Minimum compressor power (Carnot reversible case)

T_H = 25 + 273.15;  % K (heat sink temperature)
T_L = 12 + 273.15;  % K (evaporator temperature)
COP_Carnot = T_H / (T_H - T_L);
W_dot_min = W_dot_comp*(COP / COP_Carnot);

% Question 7

% Given data
P1 = 100 * 1000;    % Pa (100 kPa)
x1 = 0.20;          % quality at inlet
T2 = -26 + 273.15;  % K
P2 = 100 * 1000;    % Pa (same as inlet)

W_dot_in = 600;     % W (compressor power)
COP_R = 1.2;        % coefficient of performance

% Step 1: Evaporator inlet (State 1)
r1 = Solution('liquidvapor.yaml', 'HFC-134a');
setState_Psat(r1, [P1, x1]);
h1 = enthalpy_mass(r1);   

% STEP 2: Evaporator outlet (State 2)
r2 = Solution('liquidvapor.yaml', 'HFC-134a');
set(r2, 'T', T2, 'P', P2);
h2 = enthalpy_mass(r2);  

% STEP 3: Rate of refrigeration (Q_L)
Q_dot_L = COP_R * W_dot_in; 

% STEP 4: (a) Mass flow rate of refrigerant
m_dot = Q_dot_L / (h2 - h1);

% STEP 5: (b) Rate of heat rejected to kitchen air
Q_dot_H = Q_dot_L + W_dot_in;

