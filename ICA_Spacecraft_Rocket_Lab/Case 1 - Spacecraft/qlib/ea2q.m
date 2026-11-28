function [ q ] = ea2q( ea )
%EA2Q Summary of this function goes here
%   Detailed explanation goes here

cang = cos( ea/2 );
sang = sin( ea/2 );

q = [ cang(1,:).*cang(2,:).*cang(3,:) - sang(1,:).*sang(2,:).*sang(3,:)
      sang(1,:).*cang(2,:).*cang(3,:) - cang(1,:).*sang(2,:).*sang(3,:)
      cang(1,:).*sang(2,:).*cang(3,:) + sang(1,:).*cang(2,:).*sang(3,:)
      cang(1,:).*cang(2,:).*sang(3,:) + sang(1,:).*sang(2,:).*cang(3,:) ];
  
% q1 = [ cos(ea(3)/2) ; [0;0;1]*sin(ea(3)/2) ];            
% q2 = [ cos(ea(1)/2) ; [1;0;0]*sin(ea(1)/2) ];    
% q3 = [ cos(ea(2)/2) ; [0;1;0]*sin(ea(2)/2) ]; 
% 
% q = qmulti( q1 , q2 , q3 );

end

