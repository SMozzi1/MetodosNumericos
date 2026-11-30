function alpha = biseccion(a,b,f,eps)
    c = (a+b)/2;
    while (abs(b-c) > eps)
        if (f(b)*f(c) <= 0) 
            a = c;
        else
            b = c;
        end
        c = (a+b)/2;
    end
    
    alpha = c;
    
endfunction

deff("y = f(x)", "y = 2*sin(x)/x^2");
root = biseccion(1,5,f,10^-2);
disp("biseccion 1,5 de a", root);

root = biseccion(-5,-1,f,10^-2);
disp("biseccion -5,-1 de a", root);
// 2b

/*
clf();
x = linspace(-2,2,1000);
plot(x,exp(-x),"b",x,x.^4,"r");
xgrid();
*/
deff("y = f(x)", "y = exp(-x) - x^4");
root1 = biseccion(1,2,f,10^-2);
disp("biseccion 1,2 de b", root1);

root2 = biseccion(-2,-1,f,10^-2);
disp("biseccion 1,2 de b", root2);

x = linspace(-10,10,1000);
plot(x,log(x),"b",x,x-1,"r");
xgrid();

deff("y=f(x)", "y = log(x) - x + 1");
root3 = biseccion(0,2,f,10^-2);
disp("biseccion 0,2 de c", root3);

