%Taller MCEI
%Juliana Ch y Camilo C

a=csvread("senal_irregular_10_ciclos.csv");
b=csvread("senal_irregular_compleja_10_ciclos.csv");

plot(a);
hold on;
plot(b);
xlim([0 8000]);
ylim([-2 2]);

