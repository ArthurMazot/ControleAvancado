function [ qo ] = qsignfix( qi , qr )
%QSIGNFIX Summary of this function goes here
%   Detailed explanation goes here

if xnorm(qr+qi) < xnorm(qr-qi)
    qo = -qi;
else
    qo = +qi;
end

end

