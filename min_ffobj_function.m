function [x, fval,func_count] = min_ffobj_function(ffobj,x0,A,b,Aeq,beq,lb,ub)
% options = optimoptions('fmincon','Algorithm','sqp');
% nonlcon = [];
[x,fval,~,output] = fmincon(ffobj,x0,A,b,Aeq,beq,lb,ub);
func_count = output.funcCount;
end