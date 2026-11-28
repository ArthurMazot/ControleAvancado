function [ qo ] = qfix( qi )
%QFIX Summary of this function goes here
%   Detailed explanation goes here

s = sign2(qi(1));

qo = s*qi;

end

