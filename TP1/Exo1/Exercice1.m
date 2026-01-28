load Ex1.mat


n = 100;
t = linspace(0, 2*pi, n);

[P, D] = eigs(A);

x2 = [cos(t); sin(t)]
x1 = transpose(x2)
