function [ y ] = qeye( N )
%QEYE Summary of this function goes here
%   Detailed explanation goes here
if nargin == 0
    N = 1;
end

y = [1;0;0;0]*ones(1,N);

end

