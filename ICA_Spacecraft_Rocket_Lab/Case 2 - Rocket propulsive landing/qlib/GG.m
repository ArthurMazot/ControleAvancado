function [ G ] = GG( q )
%GG Summary of this function goes here
%   Detailed explanation goes here

n = q(1);
e = q(2:4);

G = 0.5*[ -e' ; n*eye(3)+SS(e) ];

end

