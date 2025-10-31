% Question 1

% step 1: create an object of refrigerant 

w1 = Solution('liquidvapor.yaml', 'HFC-134a');
P1_1 = 145e3;
T1_1 = -11 + 273.15;
Q1_1 = 184e3;

% Heat added to refrigerant: Q=m(hg - h1) = m(hg - hf - xhfg) = mhfg(1 - x)
% delta_S = msfg(1 - x)
% delta_S / hg - h1 = sfg / hfg
% delta_Sref = m(delta_s) = Q(sfg/hfg)

% step 2: get sfg and hfg

X1_1 = 0;
setState_Psat(w1, [P1_1, X1_1]);
h1_f = enthalpy_mass(w1);
s1_f = entropy_mass(w1);

X1_2 = 1;
setState_Psat(w1, [P1_1, X1_2]);
h1_g = enthalpy_mass(w1);
s1_g = entropy_mass(w1);

h1_fg = h1_g - h1_f;
s1_fg = s1_g - s1_f;

delta_S1ref = Q1_1*(s1_fg/h1_fg);

% step 3: entropy change of colled region
% delta_Sregion = Qin/Tsurr

delta_S1region = -Q1_1/T1_1;

% step 4: net entropy change

delta_S1 = delta_S1region + delta_S1ref;

%--------------------------------------------------------------------------------------------------

% Question 2

% step 1: Create an object water 

w2 = Solution('liquidvapor.yaml', 'water');

%step 2: set intial state:

T2_1 = 58 + 273.15;
P2_1 = 385e3;
m2 = 2.5;

set(w2, 'T', T2_1, 'P', P2_1 );

% step 3: get entropy and specific volume
v2_1 = 1/density(w2);
s2_1 = entropy_mass(w2);

%step 4: set state 2
V2_1 = m2*v2_1;
V2_2 = 2*V2_1;
v2_2 = V2_2/m2;

P2_2 = 40e3;

setState_PV(w2, [P2_2,v2_2 ]);
% step 5: get entropy
s2_2 = entropy_mass(w2);

% step 6: get delta s
delta_s2 = m2*(s2_2 - s2_1);

%--------------------------------------------------------------------------------------------------

% Question 3

w3 = Solution('liquidvapor.yaml', 'HFC-134a');
m3 = 0.82;

% step 1: set the refrigerat entring 

P3_1 = 585e3;
T3_1 = 69 + 273.15;

set(w3, 'T', T3_1, 'P', P3_1);

v3_1 = 1/density(w3);
s3_1 = entropy_mass(w3);

% step 2: set the refrigerat leaving

s3_2 = s3_1;        % isentropic process
P3_2 = 95e3;

setState_SP(w3, [s3_2, P3_2]);
v3_2 = 1/density(w3);

% step3 : get velocities

AC3_inlet = 0.5;
AC3_outlet = 1;

V3_inlet = (m3*v3_1)/AC3_inlet;
V3_outlet = (m3*v3_2)/AC3_outlet;

%--------------------------------------------------------------------------------------------------

% Question 4

w4 = Solution('liquidvapor.yaml', 'HFC-134a');

% step1: set intial state:

P4_1 = 315e3;
T4_1 = 41.5 + 273.15;

set(w4, 'T', T4_1, 'P', P4_1 );

% step2: get required quanties

s4_1 = entropy_mass(w4);
u4_1 = intEnergy_mass(w4);

% step3: set state 2

x4_2 = 0.45;
T4_2 = T4_1;

setState_Tsat(w4, [T4_2, x4_2]);

s4_2 = entropy_mass(w4);
u4_2 = intEnergy_mass(w4);

delta_s4 = s4_2 - s4_1;
delta_u4 = u4_2 - u4_1;


work4 = - delta_u4 + (T4_2*delta_s4) ;
heat4 = (T4_2*delta_s4);

%--------------------------------------------------------------------------------------------------

% Question 5


% step 1: create water object

w5 = Solution('liquidvapor.yaml', 'water');

% step2: set inlet conditions

P5_1 = 37e3;
T5_1 = 157 + 273.15;

set(w5, 'T', T5_1, 'P', P5_1);

s5_1 = entropy_mass(w5);

% step3: set outlet condtions

P5_2 = 310e3;
s5_2 = s5_1;

setState_SP(w5,  [s5_2,  P5_2]);

T5_outlet = temperature(w5);
H5_outlet = enthalpy_mass(w5);

%--------------------------------------------------------------------------------------------------

%Question 6


%step1: create water object
w6 = Solution('liquidvapor.yaml', 'water');

cp6_water = cp_mass(w6);
c6_copper = 0.385e3; %from textbook

%step2: calculate final equilibrium temrature

m6_water = 90;
m6_copper = 50;
T6_1_copper = 140 + 273.15;
T6_1_water = 10 + 273.15;

% Qlosscopper = Qgainwater 

T6_2 = (m6_copper*c6_copper*T6_1_copper + m6_water*cp6_water*T6_1_water)/(m6_copper*c6_copper + m6_water*cp6_water)


%step3: entropy calculation

deltas_6_copper = m6_copper*c6_copper*log(T6_2/T6_1_copper);
deltas_6_water = m6_water*cp6_water*log(T6_2/T6_1_water);

delta_S6 = deltas_6_copper + deltas_6_water

%--------------------------------------------------------------------------------------------------

%Question 7

%step 1: create refrigrant object

w7 = Solution('liquidvapor.yaml', 'HFC-134a');
v7 = 0.7/60;
eff7 = 0.87;

%step 2: set inlet condtions

X7_1 = 1;
P7_1 = 100e3;

setState_Psat(w7, [P7_1, X7_1]);
s7_1 = entropy_mass(w7);
v7_1 = 1/density(w7);
h7_1 = enthalpy_mass(w7);
m7 = v7/v7_1;


%step 3: set outlet condtions

s7_2 = s7_1;
P7_2 = 1e6;

setState_SP(w7, [s7_2, P7_2]);
T7_outlet = temperature(w7);
v7_2 = 1/density(w7);
h7_2 = enthalpy_mass(w7);


H7_outlet = h7_1 + (h7_2 - h7_1)/eff7;

Power7 = m7*(H7_outlet - h7_1);

%--------------------------------------------------------------------------------------------------

%Question 8

% step 1: set object air

w8 = Solution('air.yaml', 'air');
eff8 = 0.94;

%step2: set inlet condtions

P8_1 = 262e3;
T8_1 = 740 + 273.15;
V8_inlet = 80;

set(w8, 'T', T8_1, 'P', P8_1);

s8_1 = entropy_mass(w8);
h8_1 = enthalpy_mass(w8);

% step 3: set out let conditions

P8_2 = 83e3;
s8_2 = s8_1;

setState_SP(w8, [s8_2, P8_2]);

T8_exit = temperature(w8);
h8_2 = enthalpy_mass(w8);

H8_exit = h8_1 - (h8_1 - h8_2)*eff8;
 
V8_out = sqrt(2*(h8_1 - H8_exit) + (80*80));

%--------------------------------------------------------------------------------------------------

% Question 9

% step1: set water object

w9 = Solution('liquidvapor.yaml', 'water');

% step 2: get heat exchange from temprature change of coald water:
T9_cin = 10.5 + 273.15;
T9_cout = 72.3 + 273.15;
m9_c = 0.95;

cp9 = cp_mass(w9);

Q9_dot = 0.95*(cp9*(T9_cout - T9_cin));

% step 3: get exit temprature of hot water

T9_hin = 82.5 + 273.15;
m9_h = 1.6;

T9_hout = T9_hin - (Q9_dot/(m9_h*cp9));

% step 4: calculate entropy 

s9_c = m9_c*cp9*log(T9_cout/T9_cin);
s9_h = m9_h*cp9*log(T9_hout/T9_hin);

S9_gen = s9_c + s9_h;

%--------------------------------------------------------------------------------------------------

%Question 10

%step 1: set water object

w10 = Solution('liquidvapor.yaml', 'water');
m10 = 40000/3600 ;
w_dot_shaft = 8.2e6;
T10_s = 25 + 273.15;

% step 2: inlet conditions

P10_1 = 7.8e6;
T10_1 = 490 + 273.15;

set(w10, 'T', T10_1, 'P', P10_1);
s10_1 = entropy_mass(w10);
h10_1 = enthalpy_mass(w10);


% step 3: outlet conditions

P10_2 = 42e3;
X10_2 = 1;

setState_Psat(w10, [P10_2, X10_2]);

s10_2 = entropy_mass(w10);
h10_2 = enthalpy_mass(w10);

Q10_dot = w_dot_shaft + (m10*(h10_2)) - (m10*(h10_1));

Sgen10_dot = (m10*s10_2) - (m10*s10_1) - (Q10_dot/T10_s);

%----------------------------------------------------------------------------------------
 












