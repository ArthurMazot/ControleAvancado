function [ G0 ] = transrot_graphic_special( G1 , a , legs_center )
%TRANSROT_GRAPHIC Summary of this function goes here
%   Detailed explanation goes here

n = 4;

G0 = G1;

for i=1:n 
    
    switch i
        case 1
            q = aa2q( a , [0 -1 0]' );
        case 2
            q = aa2q( a , [0  1 0]' );   
        case 3
            q = aa2q( a , [1 0 0]' );
        case 4
            q = aa2q( a , [-1 0 0]' );   
    end 
    G0{i} = add( qrot( q , add(G1{i},-legs_center(:,i)) ) ,  legs_center(:,i)  );
end



end

