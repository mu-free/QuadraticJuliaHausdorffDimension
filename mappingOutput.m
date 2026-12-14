function output=mappingOutput(basepoint,n,c)

% Build a permutation matrix that will shift each entry of basepoint down and cycle the bottom entry up to the top
permatrix=zeros(n);
permatrix(1,n)=1;
for ii=2:n
	permatrix(ii,ii-1)=1;
end

rotatedvector=permatrix*basepoint;
fcvalues=rotatedvector.^2+c;
output=basepoint-fcvalues;
end



