function [ qc ] = qconj( q )
%QCONJ Summary of this function goes here
%   Detailed explanation goes here

qc = [  q(1,:)
       -q(2:4,:) ];
   
end

