function [ q ] = v2q( v )
%V2Q Summary of this function goes here
%   Detailed explanation goes here

N = size(v,2);

q = [ zeros([1 N]) ;   v   ];
  
end

