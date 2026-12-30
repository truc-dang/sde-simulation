% Strong and Weak Convergence of Numerical Methods for SDEs
%
% Investigates the convergence properties of
% numerical methods for stochastic differential equations.
%
% The numerical experiments examine:
%   1. Strong convergence of Euler-Maruyama (order 1/2).
%   2. Weak convergence of Euler-Maruyama (order 1).
%   3. Strong convergence of the Milstein method (order 1).

clear; clc; close all;
randn('state',100)

%% Strong convergence of Euler-Maruyama

randn('state',100)
lambda = 2; mu = 1; Xzero = 1; 
T = 1; N = 2^9; dt = T/N; 
M = 1000; 
Xerr = zeros(M,5); 
for s = 1:M, 
dW = sqrt(dt)*randn(1,N); 
W = cumsum(dW); 
Xtrue = Xzero*exp((lambda-0.5*mu^2)+mu*W(end));
for p = 1:5
R = 2^(p-1); Dt = R*dt; L = N/R; 
Xtemp = Xzero;
for j = 1:L
Winc = sum(dW(R*(j-1)+1:R*j));
Xtemp = Xtemp + Dt*lambda*Xtemp + mu*Xtemp*Winc;
end
Xerr(s,p) = abs(Xtemp - Xtrue); 
end
end
Dtvals = dt*(2.^([0:4]));
subplot(221) 
loglog(Dtvals,mean(Xerr),'b*-'), hold on
loglog(Dtvals,(Dtvals.^(.5)),'r--'), hold off 
axis([1e-3 1e-1 1e-4 1])
xlabel('\Delta t'), ylabel('Sample average of | X(T) - X_L |')
title('emstrong.m','FontSize',10)

%% Weak convergence of Euler-Maruyama

A = [ones(5,1), log(Dtvals)']; rhs = log(mean(Xerr)');
sol = A\rhs; q = sol(2)
resid = norm(A*sol - rhs)

lambda = 2; mu = 0.1; Xzero = 1; T = 1;
M = 50000; 
Xem = zeros(5,1); 
for p = 1:5
Dt = 2^(p-10); L = T/Dt; 
Xtemp = Xzero*ones(M,1);
for j = 1:L
Winc = sqrt(Dt)*randn(M,1);

Xtemp = Xtemp + Dt*lambda*Xtemp + mu*Xtemp.*Winc;
end
Xem(p) = mean(Xtemp);
end
Xerr = abs(Xem - exp(lambda));
Dtvals = 2.^([1:5]-10);
subplot(222)
loglog(Dtvals,Xerr,'b*-'), hold on
loglog(Dtvals,Dtvals,'r--'), hold off
axis([1e-3 1e-1 1e-4 1])
xlabel('\Delta t'), ylabel('| E(X(T)) - Sample average of X_L |')
title('emweak.m','FontSize',10)

%% Strong convergence of the Milstein method

A = [ones(p,1), log(Dtvals)']; rhs = log(Xerr);
sol = A\rhs; q = sol(2)
resid = norm(A*sol - rhs)


r = 2; K = 1; beta = 0.25; Xzero = 0.5; 
T = 1; N = 2^(11); dt = T/N; 
M = 500; 
R = [1; 16; 32; 64; 128]; 
dW = sqrt(dt)*randn(M,N); 
Xmil = zeros(M,5); 
for p = 1:5
Dt = R(p)*dt; L = N/R(p);
Xtemp = Xzero*ones(M,1);
for j = 1:L
Winc = sum(dW(:,R(p)*(j-1)+1:R(p)*j),2);
Xtemp = Xtemp + Dt*r*Xtemp.*(K-Xtemp) + beta*Xtemp.*Winc ...
+ 0.5*beta^2*Xtemp.*(Winc.^2 - Dt);
end
Xmil(:,p) = Xtemp; 
end
Xref = Xmil(:,1); 
Xerr = abs(Xmil(:,2:5) - repmat(Xref,1,4)); 
mean(Xerr); 
Dtvals = dt*R(2:5); 
subplot(224) 
loglog(Dtvals,mean(Xerr),'b*-'), hold on
loglog(Dtvals,Dtvals,'r--'), hold off 
axis([1e-3 1e-1 1e-4 1])
xlabel('\Delta t')
ylabel('Sample average of | X(T) - X_L |')
title('milstrong.m','FontSize',10)

A = [ones(4,1), log(Dtvals)]; rhs = log(mean(Xerr)');
sol = A\rhs; q = sol(2)
resid = norm(A*sol - rhs)