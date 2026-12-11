clear;
clc;

% Geometry (mm)
h = UC(25.5, 0.02, 'h');
t = UC(6.6, 0.02, 't');
L = UC(190, 0.5, 'L');

% Young's modulus (MPa)
E = 70000;

% Maximum applied load (N)
P = 3000;

% Area moment of inertia (mm^4)
I = t*h^3/12;

% Theoretical stiffness (N/mm)
k = 48*E*I/L^3;

% Maximum longitudinal stress (MPa)
sigma_xx = P*L*h/(8*I);

% Approximate 95% uncertainties
k_err = 1.96*k.Err;
sigma_xx_err = 1.96*sigma_xx.Err;

% Display results
fprintf('Stiffness (N/mm): %.2f +/- %.2f\n', ...
    k.Value, k_err);

fprintf('Maximum longitudinal stress (MPa): %.2f +/- %.2f\n', ...
    sigma_xx.Value, sigma_xx_err);