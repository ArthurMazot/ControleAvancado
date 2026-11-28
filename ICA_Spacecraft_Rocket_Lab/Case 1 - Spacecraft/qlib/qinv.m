function [ qi ] = qinv( q )
%QINV Summary of this function goes here
%   Detailed explanation goes here

qi = qconj(q) ./ ( ones([4 1])*xnorm_2(q) );

end

