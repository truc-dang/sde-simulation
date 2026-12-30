% This example estimates the expected value of U(t) = exp(t + 0.5*W(t)) 
% using 1000 Brownian paths and compares the numerical result with the 
% analytical expectation E[U(t)] = exp(9*t/8).

randn('state',100) 
T = 1; N = 500; dt = T/N; t = [dt:dt:1];
M = 1000; 
dW = sqrt(dt)*randn(M,N); 
W = cumsum(dW,2); 
U = exp(repmat(t,[M 1]) + 0.5*W);
Umean = mean(U);
f = @(t) exp(9./8.*t);
x = [0,t];
plot([0,t],[1,Umean],'b-'), hold on
plot([0,t],[ones(5,1),U(1:5,:)],'r-'), 
plot(x,f(x),'g-'),hold off 
xlabel('t','FontSize',16)
ylabel('U(t)','FontSize',16,'Rotation',0,'HorizontalAlignment','right')