function [ y ] = xdot( x , T )
%QDOT Summary of this function goes here
%   Detailed explanation goes here

x_next = circshift( x , [0 -1] );

y = (x_next-x)/T;

end

