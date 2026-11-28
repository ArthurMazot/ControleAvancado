function [ R ] = q2R( q )
%GET_R Summary of this function goes here
%   Detailed explanation goes here

S = SS( q(2:4) );
R = eye(3) + 2*( q(1)*S + S^2 );

end

