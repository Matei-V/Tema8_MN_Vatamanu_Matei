x = 1:100;
var_1 = zeros(100, 1);
var_2 = zeros(100, 1);

for i = 10:100
    A = randn(i);
    A = A * (A');
    b = randn(i, 1);
    tic;
    
  
    z = linsolve(A, b);
    var_1(i) = toc;

    tic;
    z = A\b;
    var_2(i) = toc;
    
end