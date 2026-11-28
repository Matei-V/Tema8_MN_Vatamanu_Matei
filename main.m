%Tema MN 8 - Vatamanu Matei

clc; clear; close all;

x = logspace(1, 4, 100);
var_1 = zeros(1, 100);
var_2 = zeros(1, 100);

opts.POSDEF = true;
opts.SYM = true;

idx = 1

for i = x
    A = randn(floor(i));
    A = A * (A') + 100*eye(floor(i));
    b = randn(floor(i), 1);
        
    tic;
    linsolve(A, b, opts);
    var_1(idx) = toc;

    tic;
    A\b;
    
    var_2(idx) = toc;
    idx = idx + 1
end
disp(size(x))
disp(size(var_2));
figure(1);
plot(x, var_1, "x", x, var_2, "o");
legend("linsolve", "A\b");