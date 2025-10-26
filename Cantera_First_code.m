% create an object 
% Step 2: set the state of the object using known intensive properties
% thus will get the unknown intensive properties

% step 1: Create an object

W = Solution('liquidvapor.yaml', 'water');

% Step 2: Set known Properties 

T1 = 120 + 273.15;  % temprature setting 
x1 = 0.50;          % quality setting

w = Solution('liquidvapor.yaml' , 'water');     % setting object
setState_Tsat(w, [T1,x1]);                      % setting properties for the object
h1 = enthalpy_mass(w);                          % to get enthalpy 
u1 = intEnergy_mass(w);                         % to get internal energy
v1 = 1/density(w);                              % get specific volume 
p1 = pressure(w);                               % get pressure
x1 = vaporFraction(w);                          % get vapur fraction

% Example change in state where solution is heated at constant volume 
 v2 = v1;
 T2 = 140 + 273.15;

 setState_TV(w, [T2; v2]);

 h2 = enthalpy_mass(w);
 
