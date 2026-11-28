function [ u ] = orientation_control( q , w , qr )
% Design you torque control law here
%
% q   -> rocket orientation (quaternion) [-]
% qr  -> reference orientation (quaternion) from the position control [-]
% w   -> rocket angular velocity vector [rad/s]
% u   -> rocket control torque [Nm]
   
u = [0;0;0];

end

