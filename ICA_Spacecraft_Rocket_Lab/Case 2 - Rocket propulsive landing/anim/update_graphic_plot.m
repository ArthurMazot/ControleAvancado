function update_graphic_plot( h , G , k )
%UPDATE_GRAPHIC_PLOT Summary of this function goes here
%   Detailed explanation goes here

n = size(h,1);

for i=1:n
    set(h(i),'XData',G{k}{i}(1,:),'YData',G{k}{i}(2,:),'ZData',G{k}{i}(3,:));
end

end

