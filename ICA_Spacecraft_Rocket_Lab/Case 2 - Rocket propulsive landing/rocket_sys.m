function [ dq , dw , dp , dv , dlg ] = rocket_sys( q , w , p , v , lg , u , J , M , g , w_lg , amp_lg )
%SPACECRAFT Summary of this function goes here
%   Detailed explanation goes here

dw = J\(u(1:3)-SS(w)*(J*w));

dq = HH(w)*q;

dp = v;

dv = M\(q2R(q)*[0;0;u(4)])+[0;0;-g];

dlg = -w_lg*lg + amp_lg*w_lg*u(5);

end

