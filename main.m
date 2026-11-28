%Tema MN 8 - Vatamanu Matei

clc; clear; close all;

x = 10:10:1000;
var_1 = zeros(1, 100);
var_2 = zeros(1, 100);

opts.POSDEF = true;
opts.SYM = true;

for i = x
    s1=0;
    s2=0;
    for j = 1:10
        A = randn(i);
        A = A * (A') + 100*eye(i);
        b = randn(i, 1);
        
    
        tic;
        linsolve(A, b, opts);
        s1 = s1 + toc;
        
        tic;
        A\b;
        s2 = s2 + toc;
    end
    var_1(i/10) = s1/10;
    var_2(i/10) = s2/10;
end
disp(size(x))
disp(size(var_2));
figure;
plot(x, var_1, "x", x, var_2, "o");
legend("linsolve", "A\b");