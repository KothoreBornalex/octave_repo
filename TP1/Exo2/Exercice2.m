load Ex1.mat

n = 100;
t = linspace(0, 2*pi, n);


cercle_x = cos(t);
cercle_y = sin(t);

%Cercle = [cos(t); sin(t)];

%General Form Calculation
resA_x = A(1,1) * cercle_x + A(1,2) * cercle_y;
resA_y = A(2,1) * cercle_x + A(2,2) * cercle_y;

resB_x = B(1,1) * cercle_x + B(1,2) * cercle_y;
resB_y = B(2,1) * cercle_x + B(2,2) * cercle_y;

resC_x = C(1,1) * cercle_x + C(1,2) * cercle_y;
resC_y = C(2,1) * cercle_x + C(2,2) * cercle_y;

[P_A, D_A] = eigs(A); %Valeurs propres (Importants)
[P_B, D_B] = eigs(B); %Valeurs propres (Importants)
[P_C, D_C] = eigs(C); %Valeurs propres (Importants)

lA = diag(D_A);
lB = diag(D_B);
lC = diag(D_C);



%Vecteurs propres Calcul
epsilonA1_x = P_A(1,1);
epsilonA1_y = P_A(2,1);
epsilonA2_x = P_A(1,2);
epsilonA2_y = P_A(2,2);


epsilonB1_x = P_B(1,1);
epsilonB1_y = P_B(2,1);
epsilonB2_x = P_B(1,2);
epsilonB2_y = P_B(2,2);


epsilonC1_x = P_C(1,1);
epsilonC1_y = P_C(2,1);
epsilonC2_x = P_C(1,2);
epsilonC2_y = P_C(2,2);


PA = P_A' * P_A;
PB = P_B' * P_B;
PC = P_C' * P_C;


figure(2005);


% Endomorphisme Matrice A
subplot(3, 1, 1);
hold on;

plot(resA_x, resA_y);
plot([0 lA(1)*epsilonA1_x], [0 lA(1)*epsilonA1_y]);
plot([0 lA(2)*epsilonA2_x], [0 lA(2)*epsilonA2_y]);

title("F(C)");
xlabel('Res A');
ylabel('A');
axis equal;

% Endomorphisme Matrice B

subplot(3, 1, 2);
hold on;
plot(resB_x, resB_y);
plot([0 lB(1)*epsilonB1_x], [0 lB(1)*epsilonB1_y]);
plot([0 lB(2)*epsilonB2_x], [0 lB(2)*epsilonB2_y]);

title("G(C)");
xlabel('Res B');
ylabel('B');
axis equal;



% Endomorphisme Matrice C

subplot(3, 1, 3);
hold on;

plot(resC_x, resC_y);
plot([0 lC(1)*epsilonC1_x], [0 lC(1)*epsilonC1_y]);
plot([0 lC(2)*epsilonC2_x], [0 lC(2)*epsilonC2_y]);

title("H(C)");
xlabel('Res C');
ylabel('C');
axis equal;
