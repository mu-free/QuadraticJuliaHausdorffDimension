% Input a vector of complex values, which will consist of the row of derivatives of f^n at the fixed points of f^n
% Output two rows consisting "coefficients" c and "bases" b which will form the Zn and Delta functions with terms of the form c*b^(-s)

function terms=traceFunc(W)

base=abs(W);
coeff=(1+(1-2*real(W))./(base.^2)).^-1;

terms=[coeff;base];
end
