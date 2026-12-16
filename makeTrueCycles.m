function trucycs=makeTrueCycles(trivcycs,c,permats);

% Make a 1D cell of size N, where trivcycs has the trivial cycles of length 2 through N stored
N=size(trivcycs,1)+1;
trucycs=cell(N,1);

% Just explicitly paste in the period-1 fixed points of z|-->z^2+c
% It was eventually discovered by comparison with examples in the paper that the attracting fixed point, when present, should NOT be inlcuded in the DeltaFunc
% So we need to check and make the first entry in the cycle cell either the row of both repelling fixed points or the single repelling fixed point,
%  depending on whether c is outside the Mandelbrot set or c is inside the main bulb.
fps=.5+sqrt(.25-c)*[1,-1];
if 2*min(norm(fps(1)),norm(fps(2)))>1
trucycs{1}=fps;
else
[maxnorm,maxfp]=max([norm(fps(1)),norm(fps(2))]);
trucycs{1}=fps(maxfp);
end

% Now loop through to fill the rest of the cycles
for nn=2:N
	numcycs=size(trivcycs{nn-1},2);
	blankmat=zeros(nn,numcycs);
	for jj=1:numcycs
		blankmat(:,jj)=getCycle(trivcycs{nn-1}(:,jj),c);
	end
	trucycs{nn}=blankmat;
end

% Optional - if the appropriate sized cyclic permutation matrices included as a final input, 
%  then show the result to check whether the Newton method steps correctly identified true cycles for the map z|-->z^2+c

if exist('permats')
fprintf('\nResult of checking validity of the cycles:\n')
abs(trucycs{1}.^2+c-trucycs{1})<.00000000000001
for nn=2:N
	checkmat=abs(trucycs{nn}.^2+c-permats{nn-1}*trucycs{nn})<.00000000000001
end
end

end
