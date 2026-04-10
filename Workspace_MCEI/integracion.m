clc;
clear;
close all;

% Cargar archivo CSV
datos = csvread('datos_taller7.csv');

d  = datos(:,1);
t  = datos(:,2);
ax = datos(:,3);
ay = datos(:,4);
az = datos(:,5);
