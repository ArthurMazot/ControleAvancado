function [ w ] = q2w( q , T )
%Q2W Summary of this function goes here
%   Detailed explanation goes here

w = q2v( 2*qtimes( qconj(q) , xdot(q,T) ) );

end

