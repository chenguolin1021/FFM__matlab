function [x, fval,func_count] = min_fobj_function(fobj,x0,A,b,Aeq,beq,lb,ub)
% options = optimoptions('fmincon','Algorithm','sqp');
% nonlcon = [];
[x,fval,~,output] = fmincon(fobj,x0,A,b,Aeq,beq,lb,ub);
func_count = output.funcCount;
end