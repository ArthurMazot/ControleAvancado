function [ y ] = xint( x , T , y0 )
%XINT Summary of this function goes here
%   Detailed explanation goes here

n = size(x,1);
N = size(x,2)-1;

if nargin == 2
    y0 = zeros(n,1);
end

x = [zeros(n,1) x(:,1:N)];

y = add( cumsum(T*x,2) , y0 );

end

