clc; clear

table1 = readtable('WaterTable.xlsx');

Tavg = 23.5;

T = table2array(table1(6:7,1));
D = table2array(table1(6:7,2));
Sw = table2array(table1(6:7,3));
Dv = table2array(table1(6:7,4));
Kv = table2array(table1(6:7,5));

Davg = interp1(T,D,Tavg)
Davg = interp1(T,Sw,Tavg)
Davg = interp1(T,Dv,Tavg)
Davg = interp1(T,Kv,Tavg)