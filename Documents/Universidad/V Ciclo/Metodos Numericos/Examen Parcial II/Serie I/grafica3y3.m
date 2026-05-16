% Grafica 3y3
[x y]=meshgrid(-10:1:10);

z1 = -x - 2*y;
z2 = (3*x - 2*y + 2)/5;
z3 = 2*x + 6*y + 2;

figure
surf(x,y,z1)
hold on
surf(x,y,z2)
surf(x,y,z3)

xlabel('X')
ylabel('Y')
zlabel('Z')

grid on
