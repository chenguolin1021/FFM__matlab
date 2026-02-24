function [fobj, A, b, Aeq, beq, lb, ub, x0, dim] = testFunction(F)
switch F
    case 'F1'  % Six-hump back camel function 
        fobj = @F1;
        A = [];
        b = [];
        Aeq = [];
        beq = [];
        lb = -3;
        ub = 3;
        dim = 2;
        x0 = [2, -2];
%         x0 = lb + (ub - lb) .* rand(1, dim);
    case 'F2' 
        fobj = @F2;
        A = [];
        b = [];
        Aeq = [];
        beq = [];
        lb = 0;
        ub = 1.2;
        dim = 1;
        x0 = 0.15;
    case 'F3' % Treccani function
        fobj = @F3;
        A = [];
        b = [];
        Aeq = [];
        beq = [];
        lb = -3;
        ub = 3;
        dim = 2;
        x0 = lb + rand(1,dim).*(ub - lb);
%         x0 = [-1, 0];
    case 'F4' % Two-dimensional function 
        fobj = @F4;
        A = [];
        b = [];
        Aeq = [];
        beq = [];
        lb = [0, -10];
        ub = [10, 0];
        dim = 2;
        x0 = lb + rand(1,dim).*(ub - lb);
        x0 = [1.449717269774343 -5.990384439180873];
        x0 = [0 0];

    case 'F5' % Three-hump camel-back function (可以)
        fobj = @F5;
        A = [];
        b = [];
        Aeq = [];
        beq = [];
        lb = -3;
        ub = 3;
        dim = 2;
        x0 = lb + rand(1,dim).*(ub - lb);
        x0 = [-2, -1];
   
    case 'F6' % Goldstein and Price function 
        fobj = @F6;
        A = [];
        b = [];
        Aeq = [];
        beq = [];
        lb = -3;
        ub = 3;
        dim = 2;
        x0 = lb + rand(1,dim).*(ub - lb);
        x0 = [1, 1];

    case 'F7' % Rosenbrock function
        fobj = @F7;
        A = [];
        b = [];
        Aeq = [];
        beq = [];
        lb = -10;
        ub = 10;
        dim = 2;
        x0 = lb + rand(1,dim).*(ub - lb);
%         x0 = [-1, -1];

    case 'F8' % Branin Function
        fobj = @F8;
        A = [];
        b = [];
        Aeq = [];
        beq = [];
        lb = [-5, 0];
        ub = [0, 15];
        dim = 2;
        x0 = lb + rand(1,dim).*(ub - lb);
        x0 = [-2 2];
%                 x0 = [-5, 5];
    case 'F9' % Rastrigin Function(可以)
        fobj = @F9;
        A = [];
        b = [];
        Aeq = [];
        beq = [];
        lb = -1;
        ub = 1;
        dim = 2;
        x0 = lb + rand(1,dim).*(ub - lb);
        x0 = [-0.2971 0.8646]; 
        x0 = [-0.5 1];
        case 'F10' % n-dimenstional Function(可以)
        fobj = @F10;
        A = [];
        b = [];
        Aeq = [];
        beq = [];
        lb = -10;
        ub = 10;
        dim = 7; 
        x0 = lb + rand(1,dim).*(ub - lb);
        x0 = [6 6 6 6 -6 -6 -6];
end
end

function o = F1(x)
o = 4*x(1)^2 - 2.1*x(1)^4 + x(1)^6/3 -...
    x(1)*x(2) - 4*x(2)^2 + 4*x(2)^4;
end

function o = F2(x)
o = -1 * (2./((x+8).^2 + 1) + 5./((x-1).^2 +1) + 8./((x-8).^2 + 1));
o = -(abs(sin(pi*(1+0.25*(x-1)))) + abs(0.25*(x-1))) + 2.5;
o = sin(10*pi*x)./(2*x) + (x - 1).^4;
o = sin(x) + sin(10*x/3);
o = -(1.4-3*x).*sin(18*x);
end

function o = F3(x)
o = x(1).^4 + 4 * x(1).^3 + 4*x(1).^2 + x(2).^2;
end

function o = F4(x)
c = 0.2; 
o1 = 1 - 2.*x(2) + c.*sin(4.*pi.*x(2)) - x(1);
o2 = x(2) - 0.5.*sin(2.*pi.*x(1));
o = o1.^2 + o2.^2;
end

function o = F5(x)
o = 2.*x(1).^2 - 1.05.*x(1).^4 + x(1).^6 ./6 - x(1).*x(2) + x(2).^2;
end

function o = F6(x)
o1 = 1 + (x(1) + x(2) + 1).^2 .* (19 - 14.*x(1) + 3.*x(1).^2 -...
    14.* x(2) + 6.*x(1).*x(2) + 3.*x(2).^2);
o2 = 30 + (2.*x(1) - 3.*x(2)).^2 .* (18 - 32.*x(1) + 12.*x(1).^2 +...
    48.*x(2) - 36.*x(1).*x(2) + 27.*x(2).^2);
o = o1 .* o2;
end

function o = F7(x)
o = 100.*(x(1).^2 -x(2)).^2 + (x(1) - 1).^2;
end

function o = F8(x)
o = (x(2) - 1.275.*x(1).^2./(pi.^2) + 5.*x(1) ./ pi - 6).^2 + ...
    10.*(1 - 0.125./pi).*cos(x(1)) + 10;
end

function o = F9(x)
o = x(1).^2 + x(2).^2 - cos(18.*x(1)) - cos(18.*x(2));
end

function o = F10(x)
n = length(x);
g1 = sum(((x(1 : end -1) - 1).^2) .* (1 + 10.*sin(pi .* x(2 : end)).^2));
o = (pi .* (10.*sin(pi.*x(1)).^2) + g1 + (x(end) - 1).^2) ./n;
end




