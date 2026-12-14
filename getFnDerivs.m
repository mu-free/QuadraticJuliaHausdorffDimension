% This is specific to functions f(z)=z^2+c.  It inputs a cell whose nth entry is an n x k  matrix where each column should be an n-cycle of the function f.
%
%  It outputs a cell whose nth entry is just a 1 x k row where entry j is the value of the derivative of f^n(z) at any point in the n-cycle in column j,
%  this is convenient to do since (f^n)'(z)=f'(z)*f'(f(z))*...*f'(f^(n-1)(z))=2z*2f(z)*2f^2(z)*...=product of 2*z_ij for all i, down the given column j.

function fnderivs=getFnDerivs(cycles)

N=size(cycles,1);
fnderivs=cell(N,1);
for nn=1:N
	numcycs=size(cycles{nn},2);
	fnderivs{nn}=ones(1,numcycs);
	doublezvals=2*cycles{nn};
	for ii=1:nn
	fnderivs{nn}=fnderivs{nn}.*doublezvals(ii,:);
	end
end

end
