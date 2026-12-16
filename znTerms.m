function zns=znTerms(fnderivs)

N=size(fnderivs,1);
zns=cell(N,1);

%We need an index-shifting variable to adjust things when we only want to use a single repelling fixed point instead of two.
% If there was an attracting fp that got cut out, the first entry of the derivatives cell will only have one element instead of two.
% In this case, we just want to shift the coefficient adjustment steps indexed one unit to the left to compensate for the missing entry of the second fp.
vv=size(fnderivs{1},2)==1;

for nn=1:N
	switch nn
		case 1
			terms=traceFunc(fnderivs{1});
		case 2
			terms=[traceFunc(fnderivs{1}.^2),traceFunc(fnderivs{2})];
			terms(1,3-vv)=2*terms(1,3-vv);
		case 3
			terms=[traceFunc(fnderivs{1}.^3),traceFunc(fnderivs{3})];
			terms(1,3-vv:4-vv)=3*terms(1,3-vv:4-vv);
		case 4
			terms=[traceFunc(fnderivs{1}.^4),traceFunc(fnderivs{2}.^2),traceFunc(fnderivs{4})];
			terms(1,3-vv)=2*terms(1,3-vv);
			terms(1,4-vv:6-vv)=4*terms(1,4-vv:6-vv);
		case 5
			terms=[traceFunc(fnderivs{1}.^5),traceFunc(fnderivs{5})];
			terms(1,3-vv:8-vv)=5*terms(1,3-vv:8-vv);
		case 6
			terms=[traceFunc(fnderivs{1}.^6),traceFunc(fnderivs{2}.^3),traceFunc(fnderivs{3}.^2),traceFunc(fnderivs{6})];
			terms(1,3-vv)=2*terms(1,3-vv);
			terms(1,4-vv:5-vv)=3*terms(1,4-vv:5-vv);
			terms(1,6-vv:14-vv)=6*terms(1,6-vv:14-vv);
		case 7
			terms=[traceFunc(fnderivs{1}.^7),traceFunc(fnderivs{7})];
			terms(1,3-vv:20-vv)=7*terms(1,3-vv:20-vv);
	end
zns{nn}=terms;
end
end
