%Bilinear Interpolation for Barometer Latitude of San Diego
clc; clear;
x1 = 29;
y1 = 32;
x2 = 30;
y2 = 34;
q00 = 0.035;
q01 = 0.030;
q10 = 0.036;
q11 = 0.031;
x = 29.64;
y = 32.7157;

C1 = BilinearCorrect(x1, y1, x2, y2, q00, q01, q10, q11, x, y)

%Bilinear interpolation for Barometer Temperature correction
x1 = 29;
y1 = 74;
x2 = 30;
y2 = 76;
q00 = 0.123;
q01 = 0.128;
q10 = 0.127;
q11 = 0.133;
x = 29.64;
y = 74.84;

C2 = BilinearCorrect(x1, y1, x2, y2, q00, q01, q10, q11, x, y)

%multiplicitive Error Propagation
%applies only when z is proportional to multiplication or division of the
%givin variables
z = 1.17104;
x = 296.953;
y = 99822.14;
dx = 0.087433295;
dy = 27.10969;

dz = multipropegation(z,x,y,dx,dy)


function C = BilinearCorrect(x1, y1, x2, y2, q00, q01, q10, q11, x, y)
Cx1 = (x2-x)/(x2-x1)*q00+(x-x1)/(x2-x1)*q10;
Cx2 = (x2-x)/(x2-x1)*q01+(x-x1)/(x2-x1)*q11;
C = (y2-y)/(y2-y1)*Cx1+(y-y1)/(y2-y1)*Cx2;
end

function dz = multipropegation(z,x,y,dx,dy)
dz = z*sqrt((dx/x)^2+(dy/y)^2);

end