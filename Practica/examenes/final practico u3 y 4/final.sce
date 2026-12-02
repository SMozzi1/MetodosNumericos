function r = puntoFijoMultiVar(x0, phi, eps, maxIter)
    iter = 0;
    err = eps + 1;
    while (err > eps && iter <= maxIter)
        nuevosVals = phi(x0); // ahora es un vector
        err = norm(nuevosVals - x0) / norm(nuevosVals);
        x0 = nuevosVals;
        iter = iter + 1;
    end
    r = x0;
endfunction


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

x4 = [1.5 ; 1.5]

function f = fvec(x)
    f = [x(1)^2 + x(2)^2 - 4 ; 
    exp(x(1)) - x(2) - 1];
endfunction

solN = newtonMultivar(x4, fvec, 10^-5, 1000);
disp("solucion newton", solN);

// para la solucion de punto fijo hay que despejar las f
