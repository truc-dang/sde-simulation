% Approximates the Ito and Stratonovich integrals of Brownian motion using 
% left-endpoint and midpoint approximations, respectively.

clear; clc; close all;
randn('state',100)

%% Generate Brownian motion
T = 1; N = 500; dt = T/N;
dW = sqrt(dt)*randn(1,N);
W = cumsum(dW);

%% Ito integral
ito = sum([0,W(1:end-1)].*dW)

%% Stratonovich integral
strat = sum((0.5*([0,W(1:end-1)]+W) ...
    + 0.5*sqrt(dt)*randn(1,N)).*dW)