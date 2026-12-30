% Linear Stability of the Euler-Maruyama Method

% Investigates the mean-square and asymptotic stability of the 
% Euler-Maruyama method applied to a linear sdes

randn('state',100)
T = 20; M = 50000; Xzero = 1;
ltype = {'b-','r--','m-.'};             

subplot(2,1,1)  
lambda = -3; mu = sqrt(3);         
for k = 1:3
    Dt = 2^(1-k);
    N = T/Dt;
    Xms = zeros(1,N); Xtemp = Xzero*ones(M,1);
    for j = 1:N
           Winc = sqrt(Dt)*randn(M,1);
           Xtemp = Xtemp + Dt*lambda*Xtemp +mu*Xtemp.*Winc;
           Xms(j) = mean(Xtemp.^2);  
    end
    semilogy([0:Dt:T],[Xzero,Xms],ltype{k},'Linewidth',2), hold on
end
legend('\Delta t = 1','\Delta t = 1/2','\Delta t = 1/4')
title('Mean-Square: \lambda = -3, \mu = \surd 3','FontSize',16)
ylabel('E[X^2]','FontSize',12), axis([0,T,1e-20,1e+20]), hold off

subplot(2,1,2) 
T = 500;
lambda = 0.5; mu = sqrt(6);
for k = 1:3
    Dt = 2^(1-k);
    N = T/Dt;
    Xemabs = zeros(1,N); Xtemp = Xzero;
    for j = 1:N
Winc = sqrt(Dt)*randn;
Xtemp = Xtemp + Dt*lambda*Xtemp + mu*Xtemp*Winc;
Xemabs(j) = abs(Xtemp);
    end
    semilogy([0:Dt:T],[Xzero,Xemabs],ltype{k},'Linewidth',2), hold on
end
legend('\Delta t = 1','\Delta t = 1/2','\Delta t = 1/4')
title('Single Path: \lambda = 1/2, \mu = \surd 6','FontSize',16)
ylabel('|X|','FontSize',12), axis([0,T,1e-50,1e+100]), hold off