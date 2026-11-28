function [ qn ] = qnormalize( q )
%QNORMALIZE Summary of this function goes here
%   Detailed explanation goes here

qn = q ./ ( ones([4 1])*xnorm(q) );
end

