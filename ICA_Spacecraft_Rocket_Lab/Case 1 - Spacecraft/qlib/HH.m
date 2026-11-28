function [ H ] = HH( w )
%GG Summary of this function goes here
%   Detailed explanation goes here

H = 0.5*[  0  -w'
           w  -SS(w) ];

end

