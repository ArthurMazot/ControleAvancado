function [ us ] = sat( u , u_min , u_max )
%SAT Summary of this function goes here
%   Detailed explanation goes here

    us = min( max( u , u_min ) , u_max );
     
end

