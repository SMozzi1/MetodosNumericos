clear
clc
function sym = Symmetric(A)
    [m,n] = size(A);
    disp(n);
    sym = 1;
    k = 1;
    while k <= n && sym > 0
        if (A(k,k+1:n)' ~= A(k+1:n,k)) then
          sym = 0;
        end
        k = k+1;
    end
endfunction

function [U,ind] = Cholesky(A)
// Factorización de Cholesky.
// Trabaja únicamente con la parte triangular superior.
//
// ind = 1  si se obtuvo la factorización de Cholesky.
//     = 0  si A no es definida positiva
//
//******************
eps = 1.0e-8
//******************

n = size(A,1);
U = zeros(n,n);

t = A(1,1)
if t <= eps then
    printf('Matriz no definida positiva.');
    ind = 0;
    return
end
U(1,1) = sqrt(t);
U(1,:) = A(1,:)/U(1,1);

    
for k = 2:n
    t = A(k,k) - U(1:k-1,k)'*U(1:k-1,k);
    if t <= eps then
        printf('Matriz no definida positiva.');
        ind = 0;
        return;
    end
    U(k,k) = sqrt(t);
    U(k, k+1:n) = ( A(k, k+1:n) - U(1:k-1, k)' * U(1:k-1, k+1:n) ) / U(k,k);
 
end
ind = 1;

endfunction

function [Q,R] = factorizacionQR(A)
    [m,n] = size(A);
    if m<n then
        printf("No se puede realizar la facotrizacion QR de esta matriz");
        return;
    end
    Q = zeros(m,n);
    R = zeros(n,n);
    
    // caso base
    v = A(:,1);
    R(1,1) = norm(v);
    Q(:,1) = v / R(1,1);
    k = 2;
    while (k <= n)
        v = A(:,k) - Q(:,1:k-1) * (Q(:,1:k-1)' * A(:,k));
        Q(:,k) = v / norm(v);
        R(1:k,k) = Q(:,1:k)' * A(:,k); // R = Qt * A (Sabemos que A = QR y Q * Qt = I)
        k = k +1;
    end
     
endfunction

A = [6 2 1 0 1; 2 5 2 1 0; 1 2 6 2 1; 0 1 2 5 2; 1 0 1 2 4];
b = [6 ; 5 ; 4 ; 1 ; 0];

sym = Symmetric(A);

disp("La matriz es simetrica pues el valor de la bandera es 1", sym);

[U, ind] = Cholesky(A);

disp("Matriz U utilizada en la factorizacion de cholesky", U);
[Q,R] = factorizacionQR(A);
disp("Matriz Q en la factorizacion QR", Q);
disp("Matriz R en la factorizacion QR", R);

//inciso c

g = U' \ b;
x = U \ g;

disp("Vector solucion x usando cholesky", x);

g1 = Q' * b;
x1 = R \ g1;

disp("Vector solucion x1 usando QR", x1);


aproxChol = norm(A*x - b);
aproxQR = norm(A*x1 - b);

disp("Aproximacion usando cholesky", aproxChol);
disp("Aproximacion usando QR", aproxQR);

// por lo tanto la aproximacion que minimiza el error es la factorizacion QR





