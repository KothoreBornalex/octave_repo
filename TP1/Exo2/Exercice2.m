load Ex1.mat

n = 100;
t = linspace(0, 2*pi, n);

Cercle = [cos(t); sin(t)];

f = A*Cercle;
g = B*Cercle;
h = C*Cercle;


[P_f, D_f] = eigs(A); %Valeurs propres (Importants)
[P_g, D_g] = eigs(B);
[P_h, D_h] = eigs(C);


Pf = P_f' * P_f;
Pg = P_g' * P_g;
Ph = P_h' * P_h;

figure(2005);

subplot(3, 1, 1);
plot(t, f);
title("F(C)");
xlabel('t');
ylabel('c');
