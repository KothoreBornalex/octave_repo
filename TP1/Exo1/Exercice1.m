load Ex1.mat


n = 100;
t = linspace(0, 2*pi, n);

[P, D] = eigs(A);

x2 = [cos(t); sin(t)]
x1 = x2'

pA = diag(x1*A*x2);
pB = diag(x1*B*x2);
pC = diag(x1*C*x2);

figure(420);

h1=subplot(1,3,1);
plot(h1, t, pA);
title("Phi A")

h2=subplot(1,3,2);
plot(h2, t, pB);
title("Phi B")

h3=subplot(1,3,3);
plot(h3, t, pC);
title("Phi C")

