function r = puntoFijo(x0, phi, eps, maxIter)
    iter = 0;
    err = abs(phi(x0) - x0) / abs(phi(x0));
    while (err > eps && iter <= maxIter)
        nuevoVal = phi(x0);
        err = abs(nuevoVal - x0) / abs(nuevoVal);
        x0 = nuevoVal;
        iter = iter + 1;
    end
    
    r = x0;
endfunction

// ejercicio 7

deff("y = f(x)", "y = (2*%pi / 5)^2 / (9.8 * tanh(4*x))");
r = puntoFijo(1,f,10^-1,100);
disp("aproximacion punto fijo", r);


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
