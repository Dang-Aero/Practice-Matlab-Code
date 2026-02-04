clc; clear;

% kp = 30;
% ki = 70;
% num = [kp ki];
% den = [1 10 20+kp ki];
% sys = tf(num, den);
% 
% step(sys)

s = tf('s');
P = 1/(s^2+10*s+20);

pidTuner(P,'p')


% kp = 350;
% ki = 300;
% kd = 50;
% k = pid(kp, ki, kd);
% T = feedback(k*P,1)
% 
% step(T)