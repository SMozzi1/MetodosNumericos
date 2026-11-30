function alpha = Newton(x0,f,df,eps,maxIter)
    err = abs(f(x0));
    iter = 0;
    while err > eps && iter < maxIter
        x0 = x0 - f(x0) / df(x0);
        err = abs(f(x0));
        iter = iter + 1;
    end
    alpha = x0;
endfunction

// ejercicio 7b

d0 = 0.2318103;
deff("y = f(x)", "y = 9.8 * x * tanh(4*x) - (2*%pi / 5)^2");
deff("y = df(x)", "y = 9.8 * (tanh(4*x) + 4*x*(1 - tanh(4*x)^2))");

d = Newton(d0, f, df, 10^-4, 1000);
l = 2*%pi / d;

disp("Numero de onda d:", d);
disp("Longitud de onda l (m):", l);
