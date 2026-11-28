function [ vn ] = vnormalize( v )
%QNORMALIZE Summary of this function goes here
%   Detailed explanation goes here

vn = v ./ ( ones([3 1])*xnorm(v) );
end

