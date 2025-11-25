A=unidrnd(10, 5, 5)
A=triu(A)
B=A*ones(5, 1)
x=A\B

C=unidrnd(10,5,5)
C=tril(C)
D=C*ones(5,1)
y=C\D

E=unidrnd(10,5,5)
F=E*ones(5,1)

nmat = 5;
G=diag(5*ones(nmat,1)) + diag(-1*ones(nmat -1 ,1),-1) + diag(-1*ones(nmat - 1,1),1);

H = 3 * ones(nmat, 1);
H(1,1) = 4;
H(end, 1) = 4;

G\H
