clear all;
clc;
global F fff_share_xmin  fff_share_fmin r;
%% 
F = 'F10';      %Select test function
[fobj, ~, ~, ~, ~, lb, ub, ~, dim] = testFunction(F); 
A = [];b = [];Aeq = [];beq = [];   
if size(lb,2) == 1
    lb = lb.*ones(1,dim);
    ub = ub.*ones(1,dim);
end
x0 = lb + (ub -lb).*rand(1,dim); 
% x0 = [-2,2];                        
%% 
initial_x0 = [];          
loc_fobj_xmin = [];       
loc_fobj_fmin = [];       
fobj_seq_count = [];      
ffobj_seq_count = [];     
r_success = 0;
success_flag = 0;

[fobj_xmin,fobj_fmin,fobj_count] =...
    min_fobj_function(fobj,x0,A,b,Aeq,beq,lb,ub);
initial_x0 = [initial_x0; x0]; 
loc_fobj_xmin = [loc_fobj_xmin;fobj_xmin];
loc_fobj_fmin = [loc_fobj_fmin;fobj_fmin];
fobj_seq_count = [fobj_seq_count,fobj_count];
k = 1;
r0 = 0.00001;
r_lb = 0.00001;
r_ub = 10000;
E = [eye(dim); ones(1, dim);-eye(dim);-ones(1,dim)];

fff_share_xmin = fobj_xmin;
fff_share_fmin = fobj_fmin;
while true 
    r = r0;
    if r > r_ub
        break;
    end
    ffobj = @filledFunction;
    for i=2*dim + 2
        x1=fobj_xmin + rand(1,dim).*E(i,:).*fobj_xmin;
        x1 = min(x1,ub);
        x1 = max(x1,lb);
        if fobj(x1) < fff_share_fmin
            x0=x1;
            [fobj_xmin,fobj_fmin,fobj_count] =...
                min_fobj_function(fobj,x0,A,b,Aeq,beq,lb,ub);
            initial_x0 = [initial_x0; x0];
            loc_fobj_xmin = [loc_fobj_xmin;fobj_xmin];
            loc_fobj_fmin = [loc_fobj_fmin;fobj_fmin];
            fobj_seq_count = [fobj_seq_count,fobj_count];
            k = k+1;
            disp('Find the minimum point in a random sequence')
            success_flag = 1;
            r0 = r_lb;
            fff_share_xmin = fobj_xmin;
            fff_share_fmin = fobj_fmin;
            break;
        else
            [ffobj_xmin,~,ffobj_count] = ...
                min_ffobj_function(ffobj,x1,A,b,Aeq,beq,lb,ub);
            ffobj_seq_count = [ffobj_seq_count,ffobj_count];
            if fobj(ffobj_xmin) < fff_share_xmin
                x0 = ffobj_xmin;
                [fobj_xmin,fobj_fmin,fobj_count] =...
                    min_fobj_function(fobj,x0,A,b,Aeq,beq,lb,ub);
                initial_x0 = [initial_x0; x0];
                loc_fobj_xmin = [loc_fobj_xmin;fobj_xmin];
                loc_fobj_fmin = [loc_fobj_fmin;fobj_fmin];
                fobj_seq_count = [fobj_seq_count,fobj_count];
                k = k+1;
                disp('Minimize the filling function and successfully find the minimum point')
                r_success = 1;
                r0 = r_lb;
                fff_share_xmin = fobj_xmin;
                fff_share_fmin = fobj_fmin;
                break;
            else
                disp('Minimizing the filling function failed to find a better advantage');
                if i == 2*dim+2
                    r0 = 10*r0;
                    break;
                else 
                    continue;
                end
            end
        end
    end
end

r0
r_success
success_flag
fff_share_xmin
fff_share_fmin
initial_x0
loc_fobj_xmin 
loc_fobj_fmin
k
fobj_seq_count
ffobj_seq_count
