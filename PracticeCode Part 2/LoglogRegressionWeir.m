clc; clear
table1 = readtable('005-Discharge_Over_weirs_Table.xlsx' );

 Q_exp = table2array(table1(13:22, 9));
 h_0 = table2array(table1(13:22, 8));

 logQ = log10(Q_exp);
 logH = log10(h_0); %log log height and flow rate

coeffs = polyfit(logH, logQ, 1); % polynomial linear regression
slope = coeffs(1)
% intercept = coeffs(2); % not using this but it is still a valid way of
% analysis

m_fixed = 2.50; %fixing the slope to 0.5
b_fixed = mean(logQ - m_fixed * logH); % using the formula provided by the lab

K = 0.6369;
logCK = mean(logQ - m_fixed * logH)
Cd = 10^(logCK)/K

logQ_fit = m_fixed * logH + b_fixed; % establishing the y-values for the plot

plot(logH, logQ, '-o b') % plotting the dots
hold on
grid on
plot(logH, logQ_fit, '--r') % plotting the fixed linear regression
% plot(logH, polyval(coeffs, logH), '--r')
xlabel('log(h0)')
ylabel('log(Qexp)')
title ('Log-Log Plot of Flow Rate vs. Liquid Height')
legend('Experimental Data', 'Thoeretical Fit')