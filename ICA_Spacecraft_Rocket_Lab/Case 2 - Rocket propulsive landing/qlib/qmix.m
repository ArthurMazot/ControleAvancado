function [ qm ] = qmix( qa , qb , h )
%QMIX Summary of this function goes here
%   Detailed explanation goes here

qm = qnormalize( (1-h)*qfix(qa)+h*qfix(qb) );

end

