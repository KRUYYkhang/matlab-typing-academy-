% Axial stress in a round bar
% All values are in SI units, so the stress comes out in Pa.
F = 12000; % axial load (N)
% 20e-3 means 20 times 10^-3, which is 20 mm in metres.
d = 20e-3; % diameter (m)
% Area of a circle. MATLAB does ^ first, then * and /.
A = pi*d^2/4; % cross-section area (m^2)
% Stress is force divided by area. The ; hides the result.
sigma = F/A; % normal stress (Pa)
% 1 MPa is one million Pa, and 1e6 means one million.
sigma_MPa = sigma/1e6;
% %.2f prints two decimals and \n starts a new line.
fprintf('Stress = %.2f MPa\n', sigma_MPa)
