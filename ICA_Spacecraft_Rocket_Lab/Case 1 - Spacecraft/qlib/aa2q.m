function [ q ] = aa2q( th , ax )
%AA2Q Summary of this function goes here
%   Detailed explanation goes here

q = [ cos(th/2)
      ax.*sin(th/2) ];
end

