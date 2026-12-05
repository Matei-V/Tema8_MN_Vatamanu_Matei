%Tema MN 8 - Vatamanu Matei

clc; clear; close all;

x = logspace(1, 4, 100);
var_1 = zeros(1, 100);
var_2 = zeros(1, 100);

opts.POSDEF = true;
opts.SYM = true;

idx = 1;
eps = 1e-13;

for i = x
    A = randn(floor(i));
    A = A * (A');
    m = max(sum(abs(A), 2));
    A = A + m*eye(floor(i));
    b = randn(floor(i), 1);

    tic;
    ans1 = linsolve(A, b, opts);
    var_1(idx) = toc;

    tic;
    ans2 = A\b;

    var_2(idx) = toc;
    
    if norm(ans1 - ans2) >= eps
        disp("Nu avem acelasi rezultat");
    else 
        idx = idx + 1;
    end
end

figure(1);
plot(x, var_1, "x", x, var_2, "o");
legend("linsolve", "A\b");
