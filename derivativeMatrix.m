% Right now this is only set up for f(z)=z^2+c, for use in getting the period n points for n~3:9

function D=derivativeMatrix(basepoint,n)

if class(basepoint)=='double'
D=eye(n);
else
D=vpa(eye(n));
end

D(1,n)=-2*basepoint(n);
for ii=2:n
	D(ii,ii-1)=-2*basepoint(ii-1);
end

end

% Doin it the HAHAHARD WAY! wtf...
%switch n
%	case n==2
		%derivativeMatrix=[1 -2*basepoint(2);-basepoint(1) 1];
	%case n==3
	%	derivativeMatrix=[1 0 -2*basepoint(3);-basepoint(1) 1 0;0 -basepoint(2) 1];
	%case n==4
	%	derivativeMatrix=[1 0 0 -2*basepoint(4);-basepoint(1) 1 0 0;0 -basepoint(2) 1 0;0 0 -basepoint(3) 1];
	%case n==5
	%	derivativeMatrix=[1 0 0 0 -2*basepoint(5);-basepoint(1) 1 0 0 0;0 -basepoint(2) 1 0 0;0 0 -basepoint(3) 1 0;0 0 0 -basepoint(4) 1];
%end
