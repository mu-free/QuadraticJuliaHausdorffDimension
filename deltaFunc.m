% s should be a column vector of desired s values

function [DeltaN,dnvals,nmz]=deltaFunc(znterms,s)

N=size(znterms,1);
ns=length(s);
nmz=zeros(N,ns);
dnvals=zeros(N,ns);

for nn=1:N
	nmz(nn,:)=znterms{nn}(1,:)*(znterms{nn}(2,:).^(-s))';
end

for nn=1:N
	switch nn
	case 1
	dvals=-nmz(1,:);
	case 2
	dvals=.5*(-nmz(2,:)+(nmz(1,:)).^2);
	case 3
	dvals=(-1/3)*nmz(3,:)+.5*nmz(1,:).*nmz(2,:)-(1/6)*nmz(1,:).^3;
	case 4
	dvals=(-1/4)*nmz(4,:)+(1/2)*((2/3)*nmz(3,:).*nmz(1,:)+(1/4)*nmz(2,:).^2)+(-1/6)*((3/2)*nmz(2,:).*(nmz(1,:).^2))+(1/24)*nmz(1,:).^4;
	case 5
	dvals=(-1/5)*nmz(5,:)+(1/2)*((2/4)*nmz(4,:).*nmz(1,:)+(1/3)*nmz(3,:).*nmz(2,:))+(-1/6)*(nmz(3,:).*(nmz(1,:).^2)+(3/4)*(nmz(2,:).^2).*nmz(1,:))+...
		(1/24)*(2*nmz(2,:).*(nmz(1,:).^3))+(-1/120)*nmz(1,:).^5;
	case 6
	dvals=(-1/6)*nmz(6,:)+(1/2)*(.25*nmz(4,:).*nmz(2,:)+(1/9)*(nmz(3,:)).^2+(2/5)*nmz(5,:).*nmz(1,:))+...
		(-1/6)*((3/4)*nmz(4,:).*(nmz(1,:)).^2+nmz(3,:).*nmz(2,:).*nmz(1,:)+(1/8)*(nmz(2,:)).^3)+...
		(1/24)*((4/3)*nmz(3,:).*(nmz(1,:)).^3+(3/2)*(nmz(2,:).^2).*(nmz(1,:).^2))+...
		(-1/120)*((5/2)*nmz(2,:).*(nmz(1,:)).^4)+(1/720)*(nmz(1,:).^6);
	case 7
	dvals=(-1/7)*nmz(7,:)+(1/2)*((1/3)*nmz(6,:).*nmz(1,:)+(1/5)*nmz(5,:).*nmz(2,:)+(1/6)*nmz(4,:).*nmz(3,:))+...
		(-1/6)*((3/5)*nmz(5,:).*(nmz(1,:).^2)+(3/4)*nmz(4,:).*nmz(2,:).*nmz(1,:)+(1/3)*nmz(3,:).^2.*nmz(1,:)+(1/4)*nmz(3,:).*nmz(2,:).^2)+...
		(1/24)*(nmz(4,:).*nmz(1,:).^3+2*nmz(3,:).*nmz(2,:).*nmz(1,:).^2+(1/2)*nmz(2,:).^3.*nmz(1,:))+...
		(-1/120)*((5/3)*nmz(3,:).*nmz(1,:).^4+(5/2)*nmz(2,:).^2.*nmz(1,:).^3)+(1/720)*(3*nmz(2,:).*nmz(1,:).^5)+(-1/(7*720))*nmz(1,:).^7;
	end
dnvals(nn,:)=dvals;
end

if N==1
DeltaN=1+dnvals;
else
DeltaN=1+sum(dnvals);
end

end
