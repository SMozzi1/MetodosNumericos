function r = Secante(x0,x1,f,eps,maxIter)
    y0 = f(x0);
    y1 = f(x1);
    err = abs(x1 - x0); // aproximacion del error con distancia entre puntos
    iter = 1;
    div0 = 0;
    while(err > eps && iter <= maxIter)
        if (f(x1) - f(x0) == 0) then
            div0 = 1;
        else
            x2 = x1 - (f(x1) * (x1 - x0)) / (f(x1) - f(x0));
            err = abs(x2 - x1);
            x0 = x1;
            x1 = x2;
            iter = iter + 1;
            end
        end
    if (div0 == 1) then
        disp("Error, division por cero");
    else
        r = x1;
    end
        
endfunction

// ejercicio 3

/*
deff("y = f(x)", "y = (x^2)/4 - sin(x)");
r = Secante(1,4,f,10^-4,1000);
disp("raiz de (x^2)/4 - sin(x)", r);
*/

// ejercicio 4

function res = repetirCos(x, i)
    k = 0;
    res = x;
    while k <= i
        res = cos(res);
        k = k+1;
        disp("reiterar coseno", res);
    end
    
endfunction

res = repetirCos(-500,100);
disp("reiterar coseno de 1", res);
