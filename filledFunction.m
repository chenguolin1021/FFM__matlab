function ffobj = filledFunction(x)

global F fff_share_xmin  fff_share_fmin r;
 [fobj,~,~,~,~,~,~,~,~]=testFunction(F);
% r = 0.01;
f0 = norm(x-fff_share_xmin, 2);
%f0 = sqrt((x - fff_share_fmin).^2); 
g = @(t) 1 .* (t >=0) + (1+t.^2) .* (t < 0); 
ffobj = 1./(1+f0.^2).* g((fobj(x) - fff_share_fmin));
end