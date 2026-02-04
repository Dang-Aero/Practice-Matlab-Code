clc; clear

num = [1.151 0.1774];
den = [1 0.739 0.921 0];

sys = tf(num,den) % writes the established numbers in transfer function format


controlSystemDesigner(sys)




% Kp = 300;
% Ki = 250;
% Kd = 50;
% 
% C = pid(Kp,Ki,Kd)
% 
% sys_cl = feedback(sys*C,1) % it turns the open loop system into a closed loop
% 
% 
% 
% t = [0:0.01:1]; % The amount of time that response of the system is allowed to run
% stp = step(0.2*sys_cl, t); % The step response of the system at 0.2 rad
% stepinfo(sys_cl) % Info about the system step response
% 
% stpinf = step(0.2*sys_cl);
% Error = 0.2 - stpinf(end)