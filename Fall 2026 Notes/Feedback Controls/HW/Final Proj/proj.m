clear; clc; close all;

s = tf('s');
P = (s+10)/((s+5)*(s-2));

% Root locus for proportional control
figure;
rlocus(P);
hold on;

% Rise time constraint: wn >= 9
theta = linspace(0, 2*pi, 1000);
plot(9*cos(theta), 9*sin(theta), 'r--', 'LineWidth', 1.5);

% Settling time constraint: Re(s) <= -8
xline(-8, 'k--', 'LineWidth', 1.5);

% Plot settings
xlim([-15 5]);
ylim([-15 15]);
axis equal;
grid on;

xlabel('Real Axis');
ylabel('Imaginary Axis');
title('Root Locus for P Control');
hold off;


%% Bode mag plots
clear; clc; close all;

s = tf('s');

% Loop transfer functions
L_P = 91/((s+5)*(s-2));
L_PD = 13*(s+7)/((s+5)*(s-2));

w = logspace(-1, 3, 1000);

% Actual Bode magnitudes
mag_P = squeeze(abs(freqresp(L_P, w)));
mag_PD = squeeze(abs(freqresp(L_PD, w)));

% DC magnitude in dB
DC = 20*log10(9.1);

% Asymptotic magnitudes in dB
asym_P = DC - 20*log10(max(1,w/2)) ...
            - 20*log10(max(1,w/5));

asym_PD = asym_P + 20*log10(max(1,w/7));

% Plot actual magnitudes
figure;
semilogx(w, 20*log10(mag_P), 'b', 'LineWidth', 1.5);
hold on;
semilogx(w, 20*log10(mag_PD), 'r', 'LineWidth', 1.5);

% Plot asymptotes
semilogx(w, asym_P, 'b--', 'LineWidth', 1.5);
semilogx(w, asym_PD, 'r--', 'LineWidth', 1.5);

% Corner frequencies
xline(2, 'k:', '2');
xline(5, 'k:', '5');
xline(7, 'k:', '7');

yline(0, 'k:');

grid on;
xlabel('Frequency (rad/s)');
ylabel('Magnitude (dB)');
title('Bode Magnitude: P vs. PD Control');

legend('P', 'PD', 'P Asymptote', 'PD Asymptote', ...
       'Location', 'southwest');
% Zoom in on the relevant frequency range
xlim([0.5 100]);
ylim([-45 25]);

hold off;