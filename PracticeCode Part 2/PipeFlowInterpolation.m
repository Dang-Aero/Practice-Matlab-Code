clc; clear

table1 = readtable('004-Pipe_Flow_Table (version 1).xlsx','Sheet', 'Water Properties');

Tavg = 21.2;

T = table2array(table1(5:6,1));
D = table2array(table1(5:6,2));
Sw = table2array(table1(5:6,3));
Dv = table2array(table1(5:6,4));
Kv = table2array(table1(5:6,5));

Davg = interp1(T,D,Tavg)
Swavg = interp1(T,Sw,Tavg)
Dvavg = interp1(T,Dv,Tavg)
Kvavg = interp1(T,Kv,Tavg)