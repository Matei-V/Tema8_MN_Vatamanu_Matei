%Tema MN 8 - Vatamanu Matei

clc; clear all; close all;

x = 10:100;
var_1 = zeros(91, 1);
var_2 = zeros(91, 1);

opts.POSDEF = true;
opts.SYM = true;

for i = 10:100
    A = randn(i);
    A = A * (A');
    b = randn(i, 1);

    tic;
    z = linsolve(A, b, opts);
    var_1(i-9) = toc;

    tic;
    z = A\b;
    var_2(i-9) = toc;
    
end

figure;
plot(x, var_1, "x", x, var_2, "o");