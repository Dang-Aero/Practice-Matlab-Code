clc; clear

table = readtable('Lab 1 Jet Momentum Lab.xlsx')

mu1 = table(2:11,9); %taking the mdotu0 from the table
exp1 = table(2:11,10);%taking the experimental force data from the table

mu2 = table(12:21,9); %taking the data of the spherical plate mdotu0 from the table
exp2 = table(12:21,10);%taking the data of the spherical plate of the experimental force from the table

mu_exp1 = [table2array(mu1) table2array(exp1)]; %turning the table data into an array so that the data can be read by matlab's function
mu_exp2 = [table2array(mu2) table2array(exp2)]; %the second data for the half spherical plate

[R1] = corrcoef(mu_exp1); % using the correlation coefficient function built into matlab
[R2] = corrcoef(mu_exp2); % the second data range for the half spherical plate correlation coefficient

correlationcoef1 = R1(2) % since the corrcoef spits out a matrix, the second value of the matrix is the coefficient
correlationcoef2 = R2(2) % same explanation for the second value of the corrcoef function