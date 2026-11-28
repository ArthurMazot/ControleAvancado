function update_trail_plot( h , TR , k )
%UPDATE_TRAIL_PLOT Summary of this function goes here
%   Detailed explanation goes here

set(h,'XData',TR(1,1:k),'YData',TR(2,1:k),'ZData',TR(3,1:k));

end

