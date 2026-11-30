
function x = newtonMultivar(x0, f, eps, maxIter)
    err = eps + 1;
    iter = 0;
    while(err > eps && iter < maxIter)
        J = numderivative(f, x0);
        if rcond(J) < 10^-15 then // por si det(J) se acerca mucho a cero
            disp("Jacobiana singular o mal condicionada");
            err = 0;
            else
            x1 = x0 - (J \ f(x0));
            err = norm(x1 - x0);
            x0 = x1;
            iter = iter + 1;
        end
    end
    x = x0;
endfunction

// ejercicio 9
function y = f9(x)
    y = [1 + x(1)^2 - x(2)^2 + exp(x(1))*cos(x(2));
         2*x(1)*x(2) + exp(x(1))*sin(x(2))];
endfunction
x0 = [-1,4];
r = newtonMultivar(x0',f9,0,5);
disp("vector sol ej 9", r);

function z = f10(x)
    z = [x(1)^2 + x(1)*(x(2))^3 - 9 ;
     3*x(1)^2*x(2) - 4 - x(2)^3];
endfunction
a = [1.2;2.5];
b = [-2;2.5];
c = [-1.2;-2.5];
d = [2;-2.5];

ra = newtonMultivar(a,f10,10^-6,1000);
rb = newtonMultivar(b,f10,10^-6,1000);
rc = newtonMultivar(c,f10,10^-6,1000);
rd = newtonMultivar(d,f10,10^-6,1000);

disp("Sol ejercicio 10 vect a", ra);
disp("Sol ejercicio 10 vect b", rb);
disp("Sol ejercicio 10 vect c", rc);
disp("Sol ejercicio 10 vect d", rd);

// ejercicio 11

// forma escalar

function m = f11(x)
    [n,p] = size(x);
    m = zeros(1,p);
    for i = 1 : p
        m(i) = f
    end
endfunction

function g = calc_grad(x,f)
    g = numderivative(f,x);
endfunction

// ahora le paso el gradiente como vector de funciones

grad = newtonMultivar(x0)
