function [ y ] = add( a , b )
%ADD Summary of this function goes here
%   Detailed explanation goes here

if size(b,2) == 1
    
    N = size(a,2);
    y = a + b*ones(1,N);
    
else
    
    y = a+b;
    
end

end

