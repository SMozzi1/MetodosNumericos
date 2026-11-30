function alph = regulaFalsi(x0,x1,f,eps,maxIter)
    err = eps + 1);
    iter = 0;
    c = 0;
    cero = 0;
    while err > eps && iter < maxIter && cero == 0
        val = f(x1);
        c = x1 - (val * (x1-x0)) / (val - f(x0));
        val_fc = f(c);
        if val_fc == 0 then
            cero = 1;
        elseif f(x0) * val_fc < 0  then
            x1 = c;
        else
            x0 = c;
        end
        err = abs(val_fc);
        iter = iter + 1;
    end
    alph = c;
endfunction
