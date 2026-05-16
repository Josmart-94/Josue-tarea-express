A = [1  2  1; -3  2 -5; 2  6 -1];
B = [0; 2; -2];
detA = det(A);
A1 = A; A1(:,1) = B;
x1 = det(A1)/detA
A2 = A; A2(:,2) = B;
x2 = det(A2)/detA
A3 = A; A3(:,3) = B;
x3 = det(A3)/detA
