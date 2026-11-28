function [ h ] = create_graphic_plot( G , color , style , line , mark  )
%CREATE_GRAPHIC_PLOT Summary of this function goes here
%   Detailed explanation goes here

n = size(G{1},2);

h = zeros(n,1);
for i=1:n
    h(i) = plot3( G{1}{i}(1,:) ,  G{1}{i}(2,:) , G{1}{i}(3,:) , style , 'color' , color(i,:) , 'linewidth' , line , 'markersize' , mark );
    hold on
end


end

