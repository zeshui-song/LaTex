clc; clear; close all;

g = 9.81; %m/s^2
A = [0 1 0 0; 0 0 g 0; 0 0 0 1; 0 0 0 0];
B_0 = [0 0 0 1];
B = B_0.';
C = eye(4);
D = zeros(4,1);

sys = ss(A,B,C,D);
%% Controllability
Co = ctrb(sys);
rank(Co);
fprintf('Rank of controllability matrix: %d\n', rank(Co));
%% Pole placement
p = [-1.4+j*1.43 -1.4-j*1.43 -5 -6];
K= place(A,B,p);
fprintf('Gains: K = [%.2f %.2f %.2f %.2f]\n', K);

%% Eigenvalues of A-BK
eigvales = eig(A-B*K);
fprintf('Eigenvalues of A-BK: %.2f + %.2fj, %.2f + %.2fj, %.2f, %.2f\n', real(eigvales(1)), imag(eigvales(1)), real(eigvales(2)), imag(eigvales(2)), real(eigvales(3)), real(eigvales(4)));

%% Initial condition response
X_0_0 = [0.3 0 5 0];
X_0 = X_0_0.';

t = 0:0.1:10;  
[y, t_out, X] = initial(sys, X_0, t);

figure;
plot(t_out, X);
grid on;
xlabel('Time (s)');
ylabel('States');
legend('x_1', 'x_2', 'x_3', 'x_4');

%% LQR
P_s = 0.5;
V_s = 1;
q_s = 10;
dotq_s = 2;
U_s = 2.2;

Q = diag([P_s^-2, V_s^-2, q_s^-2, dotq_s^-2]);
R = U_s^-2;

K_lqr = lqr(A,B,Q,R);
fprintf('LQR Gains: K = [%.2f %.2f %.2f %.2f]\n', K_lqr);
