function [ dq , dw ] = spacecraft_sys( q , w , u , J )
%SPACECRAFT Summary of this function goes here
%   Detailed explanation goes here

dw = J\(u-SS(w)*(J*w));

dq = HH(w)*q;

end

