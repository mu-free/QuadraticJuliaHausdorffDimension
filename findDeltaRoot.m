function srange=findDeltaRoot(zns,sbounds,numits)

if ~exist('numits')
numits=4;
end

srange=sbounds;

for kk=1:numits
svals=linspace(srange(1),srange(2),100);
output=deltaFunc(zns,svals');
signchangeindex=find(output(2:100).*output(1:99)<0);

if size(signchangeindex,2)>1
fprintf("\nfound more than one root, using the biggest to go forward\n")
signchangeindex=signchangeindex(1,size(signchangeindex,2));
end

srange=svals(signchangeindex:signchangeindex+1)
plot(svals,output,'b.');
pause;

if isempty(srange)
fprintf("something wrong, no zero detected\n")
return
end

end
end
