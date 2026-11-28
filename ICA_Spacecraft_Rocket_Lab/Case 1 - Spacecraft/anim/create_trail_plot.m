function [ h ] = create_trail_plot( TR , color )
%CREATE_TRAIL_PLOT Summary of this function goes here
%   Detailed explanation goes here

h = plot3( NaN*TR(1,:) , NaN*TR(2,:) , NaN*TR(3,:) , '-' , 'color' , color );
hold on

end

