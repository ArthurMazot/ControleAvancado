function [thrust,legs,qr] = position_control( t , q , w , p , v , m , g )

% Control settings

burninit = 10;
thrustmax = 460e3;
angmax = 45*(pi/180);

pz_final = 20;

pz_min = 100;
pz_max = 4000;

ts_min = 10;
ts_max = 50;

pz_legs = 500;

% Computes the rocket thrust to control the vertical position

if t>=burninit
    
    suicide_thrust = m*(g+v(3)^2/(2*abs(p(3))));
    
    persistent final_thurst final
    if isempty(final)
        final = false;
    end
    
    if (~final) &&  (p(3) < pz_final);
        final = true;
        final_thurst = suicide_thrust;
    end
    
    if final
        thrust = final_thurst;
    else
        thrust = suicide_thrust  + 2*norm(v)^2;
    end
    
    thrust = sat(thrust,0,thrustmax);
    
else  
    thrust = 0; 
end
        
% Computes the orientation reference to control the lateral position
    
if thrust > 0
    
    ts = interp1( [pz_min  pz_max] , [ts_min   ts_max] , sat( p(3) , pz_min , pz_max ) );

    omg=8/ts;

    a = 2*(thrust/m); 

    kp = omg^2/a;
    kv = 2*omg/a;

    K = [0  -kp   0   -kv
         kp  0    kv   0    ];

    x = [ p(1:2) ;  v(1:2) ];

    u = sat( -K*x , -sin(angmax/2)*[1;1] , sin(angmax/2)*[1;1] );

    qr = [ sqrt(1-u'*u) ; u ; 0 ];
    
else
    
    % Use the retrograde orientation when the engine is off

    R = q2R(q);
    xx = R(:,1);

    zz = -v/xnorm(v);
    yy = vcross(zz,xx);
    xx = vcross(yy,zz);
    
    qr = R2q( [xx yy zz] );
        
end

% Open the rocket legs when close to the ground level

if p(3) < pz_legs
    legs=1;
else
    legs=0;
end
    
end

