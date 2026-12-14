% This function automates the following steps for estimating the dimension: 
%  -obtaining the cycles for the chosen parameter c
%  -collecting the cycle-derivatives/derivatives of F^n at fps of F^n
%  -combining those cycle derivatives into the bases of the "Zn" components of "DeltaN"

function [trucycs,permats,fnderivs,zns]=buildZetaFunc(c,N)

if N==1
trucycs=cell(1,1);
trucycs{1}=-.5+[sqrt(.25-c),-sqrt(.25-c)];
else
[trivcycs,permats]=trivialCycles(N);
trucycs=makeTrueCycles(trivcycs,c,permats);
end

fnderivs=getFnDerivs(trucycs);
zns=znTerms(fnderivs);

end
