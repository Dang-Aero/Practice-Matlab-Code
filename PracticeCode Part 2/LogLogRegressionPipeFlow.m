clc; clear
table1 = readtable('004-Pipe_Flow_Table (version 1).xlsx', 'VariableNamingRule','preserve');

 vl = table2array(table1(16:29, 12));
 h_lwater = table2array(table1(16:29, 10));

 logv_lam = log10(vl(1:9));
 logh_lam = log10(h_lwater(1:9)); %log log velocity and head loss for laminar

  logv_tur = log10(vl(10:14));
 logh_tur = log10(h_lwater(10:14)); %log log velocity and head loss turbulent

coeffs1 = polyfit(logv_lam, logh_lam, 1); % polynomial linear regression
slope1 = coeffs1(1)
intercept = coeffs1(2)

coeffs2 = polyfit(logv_tur, logh_tur, 1); % polynomial linear regression
slope2 = coeffs2(1)
intercept = coeffs2(2)

b_lam_fixed = mean(logh_lam - logv_lam);
logh_lam_fixed = logv_lam + b_lam_fixed;

b_tur_fixed = mean(logh_tur - 2*logv_tur);
logh_tur_fixed = 2*logv_tur + b_tur_fixed;

hold on
grid on
% plot(logv_lam, logh_lam, '-o b') % plotting the dots
plot(logv_tur, logh_tur, '-o r')

% plot(logv_lam, polyval(coeffs1, logv_lam), '--r')
% plot(logv_tur, polyval(coeffs2, logv_tur), '--g')

% plot(logv_lam, logh_lam_fixed)
plot(logv_tur, logh_tur_fixed)

xlabel('log(v)')
ylabel('log(h_L_{water})')
title ('Log-Log Plot of Velocity vs. Head Loss')
legend('Experimental Turbulent flow Data', 'Turbulent fixed slope Fit')
% annotation('textbox', [0.5 0.2 0.1 0.1], 'String', ['Laminar Slope=', num2str(slope1)])
annotation('textbox', [0.7 0.5 0.1 0.1], 'String', ['Turbulent Slope=', num2str(slope2)])