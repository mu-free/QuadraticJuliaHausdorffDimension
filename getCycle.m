function finalcycle=getCycle(zerocycle,c,precis)

n=length(zerocycle);

if ~exist("precis")
precis=.000000000000001;
end

numsteps=ceil(abs(c)/.003);
cvec=linspace(0,c,numsteps+1);
cycles=[zerocycle,zeros(n,numsteps)];

for jj=2:numsteps+1
	output=newtonMethod(cycles(:,jj-1),precis,cvec(jj));
	cycles(:,jj)=output(:,size(output,2));
end

finalcycle=cycles(:,numsteps+1);

end
