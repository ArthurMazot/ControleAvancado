function [ G0 ] = transrot_graphic( G1 , q , t )
%TRANSROT_GRAPHIC Summary of this function goes here
%   Detailed explanation goes here

if nargin == 2
    t = [0 0 0]';
end

n = size(G1,2);

G0 = G1;

for i=1:n 
    G0{i} = add( qrot( q , G1{i} ) ,  t  );
end



end

