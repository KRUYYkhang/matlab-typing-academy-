% Axial stress in a second round bar
F = 25000; % axial load (N)
d = 16e-3; % diameter (m)
A = pi*d^2/4; % cross-section area (m^2)
sigma = F/A; % normal stress (Pa)
sigma_MPa = sigma/1e6;
fprintf('Stress = %.2f MPa\n', sigma_MPa)
