%Tema MN 8 - Vatamanu Matei

clc; clear; close all;

x = logspace(1, 4, 100);
var_1 = zeros(1, 100);
var_2 = zeros(1, 100);

opts.POSDEF = true;
opts.SYM = true;

idx = 1
eps = 1e-13;

for i = x
    A = randn(floor(i));
    A = A * (A') + 100*eye(floor(i));
    b = randn(floor(i), 1);

    tic;
    x = linsolve(A, b, opts);
    var_1(idx) = toc;

    tic;
    y = A\b;

    var_2(idx) = toc;
    if norm(x - y) >= eps
        disp("Nu avem acelasi rezultat");
    else 
        idx = idx + 1
    end
end

figure(1);
plot(x, var_1, "x", x, var_2, "o");
legend("linsolve", "A\b");
