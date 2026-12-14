% This function will have to depend on a function derivativeMatrix.m to compute the linearization at each new step
% We are just making an executive decision that maxiters will be set at 100 - 
%  we assume that any desired precision (within double range) will be reached well before that, if it's going to converge at all.

function output=newtonMethod(basepoint,precision,c)
n=length(basepoint);
orbit=[basepoint,zeros(n,100)];
stepnum=1;
dev=8;
while dev>precision && stepnum<101
	stepnum++;
	basepoint=basepoint-inv(derivativeMatrix(basepoint,n))*mappingOutput(basepoint,n,c);
	orbit(:,stepnum)=basepoint;
	if stepnum>3
	lastfew=orbit(:,(stepnum-3):stepnum);
	meanvec=(mean(lastfew'))';
	meandevs=lastfew-meanvec;
	sumsqrs=(sum(sum(meandevs.^2)));
	dev=sqrt(sumsqrs/3);
	end
end
output=orbit(:,1:stepnum);
end


