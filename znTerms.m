function zns=znTerms(fnderivs)

N=size(fnderivs,1);
zns=cell(N,1);

for nn=1:N
	switch nn
		case 1
			terms=traceFunc(fnderivs{1});
		case 2
			terms=[traceFunc(fnderivs{1}.^2),traceFunc(fnderivs{2})];
			terms(1,3)=2*terms(1,3);
		case 3
			terms=[traceFunc(fnderivs{1}.^3),traceFunc(fnderivs{3})];
			terms(1,3:4)=3*terms(1,3:4);
		case 4
			terms=[traceFunc(fnderivs{1}.^4),traceFunc(fnderivs{2}.^2),traceFunc(fnderivs{4})];
			terms(1,3)=2*terms(1,3);
			terms(1,4:6)=4*terms(1,4:6);
		case 5
			terms=[traceFunc(fnderivs{1}.^5),traceFunc(fnderivs{5})];
			terms(1,3:8)=5*terms(1,3:8);
		case 6
			terms=[traceFunc(fnderivs{1}.^6),traceFunc(fnderivs{2}.^3),traceFunc(fnderivs{3}.^2),traceFunc(fnderivs{6})];
			terms(1,3)=2*terms(1,3);
			terms(1,4:5)=3*terms(1,4:5);
			terms(1,6:14)=6*terms(1,6:14);
		case 7
			terms=[traceFunc(fnderivs{1}.^7),traceFunc(fnderivs{7})];
			terms(1,3:20)=7*terms(1,3:20);
	end
zns{nn}=terms;
end
end
