%Tema MN 8 - Vatamanu Matei

clc; clear all; close all;

x = 10:10:1000;
var_1 = zeros(1, 100);
var_2 = zeros(1, 100);

opts.POSDEF = true;
opts.SYM = true;

for i = 10:10:1000
    A = randn(i);
    A = A * (A');
    b = randn(i, 1);

    tic;
    z = linsolve(A, b, opts);
    var_1(i/10) = toc;

    tic;
    z = A\b;
    var_2(i/10) = toc;
    
end
disp(size(x))
disp(size(var_2));
figure;
plot(x, var_1, "x", x, var_2, "o");