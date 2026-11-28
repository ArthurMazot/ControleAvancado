function [ q ] = R2q( R )
%R2Q Summary of this function goes here
%   Detailed explanation goes here

q = qeye;

tr = trace(R);

if (tr > 0)

    sqtrp1 = sqrt( tr + 1.0 );
    
    q(1) = 0.5*sqtrp1;
    q(2) = (R(3, 2) - R(2, 3))/(2.0*sqtrp1);
    q(3) = (R(1, 3) - R(3, 1))/(2.0*sqtrp1);
    q(4) = (R(2, 1) - R(1, 2))/(2.0*sqtrp1);
else
    d = diag(R);
    
    if ((d(2) > d(1)) && (d(2) > d(3)))
                
        % max value at R(2,2,i)
        sqdip1 = sqrt(d(2) - d(1) - d(3) + 1.0 );
        
        q(3) = 0.5*sqdip1;
        
        if ( sqdip1 ~= 0 )
            sqdip1 = 0.5/sqdip1;
        end
        
        q(1) = (R(1, 3) - R(3, 1))*sqdip1;
        q(2) = (R(2, 1) + R(1, 2))*sqdip1;
        q(4) = (R(3, 2) + R(2, 3))*sqdip1;
    elseif (d(3) > d(1))
                
        % max value at R(3,3,i)
        sqdip1 = sqrt(d(3) - d(1) - d(2) + 1.0 );
        
        q(4) = 0.5*sqdip1;
        
        if ( sqdip1 ~= 0 )
            sqdip1 = 0.5/sqdip1;
        end
        
        q(1) = (R(2, 1) - R(1, 2))*sqdip1;
        q(2) = (R(1, 3) + R(3, 1))*sqdip1;
        q(3) = (R(3, 2) + R(2, 3))*sqdip1;
    else
               
        % max value at R(1,1,i)
        sqdip1 = sqrt(d(1) - d(2) - d(3) + 1.0 );
        
        q(2) = 0.5*sqdip1;
        
        if ( sqdip1 ~= 0 )
            sqdip1 = 0.5/sqdip1;
        end
        
        q(1) = (R(3, 2) - R(2, 3))*sqdip1;
        q(3) = (R(2, 1) + R(1, 2))*sqdip1;
        q(4) = (R(1, 3) + R(3, 1))*sqdip1;
    end
end

end

