function [ ea ] = q2ea( q )
%GET_ANGLES Summary of this function goes here
%   Detailed explanation goes here

m12 = 2*( q(2,:).*q(3,:)-q(1,:).*q(4,:) );
m22 = q(1,:).^2-q(2,:).^2+q(3,:).^2-q(4,:).^2;
m32 = 2*( q(3,:).*q(4,:)+q(1,:).*q(2,:) );
m31 = 2*( q(2,:).*q(4,:)-q(1,:).*q(3,:) );
m33 = q(1,:).^2-q(2,:).^2-q(3,:).^2+q(4,:).^2;


ea = [ asin( m32 )
       atan2( -m31 , m33 )
       atan2( -m12 , m22 ) ];

end

