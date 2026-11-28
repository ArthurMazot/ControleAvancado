function u = control( t , q , qr , w )
% Design you torque control law here
%
% q   -> rocket orientation (quaternion) [-]
% qr  -> reference orientation (quaternion) from the position control [-]
% w   -> rocket angular velocity vector [rad/s]
% u   -> rocket control torque [Nm]

global K
qe = qtimes(qconj(qr), q);
u = -K(1)*sign2(qe(1))*qe(2:4) -K(2)*w;

end

