function [ y ] = vcross( a , b )
%VCROSS Summary of this function goes here
%   Detailed explanation goes here

   
   y = [ - a(3,:).*b(2,:) + a(2,:).*b(3,:)
           a(3,:).*b(1,:) - a(1,:).*b(3,:)
         - a(2,:).*b(1,:) + a(1,:).*b(2,:)  ];
           
end

