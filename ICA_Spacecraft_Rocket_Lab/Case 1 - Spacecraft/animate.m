function animate( t , p , q , pr , qr )
%ANIMATE_VEHICLE Summary of this function goes here
%   Detailed explanation goes here

%% Animation period

N = length( t );

%% Plot Limits

clearance = 1.2;

px_max = max( p(1,:) ) + clearance;
px_min = min( p(1,:) ) - clearance;

py_max = max( p(2,:) ) + clearance;
py_min = min( p(2,:) ) - clearance;

pz_max = max( p(3,:) ) + clearance;
pz_min = min( p(3,:) ) - clearance;

%% Graphics construction

% Graphics arrays structure:
%
% { samples , objects } ( coordinates , points )
%
% Sufixes
% _0 -> global frame
% _1 -> local vehicle frame

u = 0.8;

a = 0.2;
b = 0.05;
c = 0.3;
d = 0.25;
e = 0.8;

ang = linspace(0,2*pi,9);

body_1{1} = [ a*sin(ang)
              a*cos(ang)
              (c/3)*(0*ang+1) ]; 
               
body_1{2} = [ b*sin(ang)
              b*cos(ang)
              (c/3+d)*(0*ang+1) ];  

body_1{3} = [ a*sin(ang)
              a*cos(ang)
             (-2*c/3)*(0*ang+1) ];
         
body_1{4} = [-a*sqrt(2)/2  -a*sqrt(2)/2   -b*sqrt(2)/2  b*sqrt(2)/2   a*sqrt(2)/2   a*sqrt(2)/2   
             -a*sqrt(2)/2  -a*sqrt(2)/2   -b*sqrt(2)/2  b*sqrt(2)/2   a*sqrt(2)/2   a*sqrt(2)/2 
             -2*c/3         c/3            c/3+d        c/3+d         c/3           -2*c/3                 ];

body_1{5} = [ a*sqrt(2)/2   a*sqrt(2)/2    b*sqrt(2)/2 -b*sqrt(2)/2  -a*sqrt(2)/2  -a*sqrt(2)/2   
             -a*sqrt(2)/2  -a*sqrt(2)/2   -b*sqrt(2)/2  b*sqrt(2)/2   a*sqrt(2)/2   a*sqrt(2)/2   
             -2*c/3         c/3            c/3+d        c/3+d         c/3           -2*c/3                    ];         

body_1{6} = [ 0      0    0      0      0    0
              a      a    b     -b     -a   -a  
             -2*c/3  c/3  c/3+d  c/3+d  c/3  -2*c/3 ];         
         
body_1{7} = [-a   -a-e  -a-e   -a       -a   -b      b      a    a+e   a+e  a        a  
              0    0     0      0        0    0      0      0    0     0    0        0   
              c/3  c/3    -2*c/3 -2*c/3  c/3  c/3+d  c/3+d  c/3  c/3  -2*c/3 -2*c/3  c/3   ]; 
                    
com_1{1}  = [  0 
               0  
               0  ]; 
                    
axes_1{1} = [ 0  u 
              0  0
              0  0 ];
    
axes_1{2} = [ 0  0 
              0  u
              0  0 ];
              
axes_1{3} = [ 0  0 
              0  0
              0  u ];
          
          
target_1{1} = [ 0  u 
                0  0
                0  0 ];
    
target_1{2} = [ 0  0 
                0  u
                0  0 ];
              
target_1{3} = [ 0  0 
                0  0
                0  u ]; 
            
%% Trails

trail = zeros(3,N);
    
%% Graphics style proprieties

             % R  G  B   
axes_color = [ 0  0  1    % x = blue
               1  0  0    % y = red
               0  1  0 ]; % z = green

axes_style = '-';
axes_line  = 3;
axes_mark  = 1;

             % R  G  B   
target_color = [ 0  0  1    % x = blue
                 1  0  0    % y = red
                 0  1  0 ]; % z = green
  
target_style = '--';
target_line  = 1;
target_mark  = 1;

              % R  G  B   
body_color = [ 0  0  0    
               0  0  0
               0  0  0
               0  0  0 
               0  0  0
               0  0  0 
               0  0  0 ];
 
body_style = '-';
body_line  = 3;
body_mark  = 1;

            % R  G  B   
com_color = [ 0  0  0 ];
 
com_style = '.';
com_line  = 1;
com_mark  = 40;

trail_color = [0   0   0];

%% Global frame transformations

com_0    = cell(1,N);
body_0   = cell(1,N);
axes_0   = cell(1,N);
target_0 = cell(1,N);

tstr = repmat([' '],N,1);

disp('Pre-rendering graphics...')

for k=1:N
        
        % Timestamp
        
        str = sprintf(['time [s] = ' num2str(t(k), '%3.1f')]);
        tstr(k,1:length(str))=str;
               
        % Rotate/Translate Graphics
        
        com_0{k}    = transrot_graphic( com_1  , q(:,k)  , p(:,k)  );
        axes_0{k}   = transrot_graphic( axes_1 , q(:,k)  , p(:,k)  );
        body_0{k}   = transrot_graphic( body_1 , q(:,k)  , p(:,k)  );

        target_0{k} = transrot_graphic( target_1 , qr(:,k) , pr(:,k) );
                
        % Trails
        
        trail(:,k) = p(:,k);
end
        

%% Plots creation

figure

set(gcf,'Position',[11    60   619   614]);

% Trails

trail_pp   = create_trail_plot( trail , trail_color  );

% Graphic objects

target_pp = create_graphic_plot( target_0 , target_color  , target_style , target_line , target_mark  );

com_pp    = create_graphic_plot( com_0    , com_color     , com_style    , com_line    , com_mark    );
axes_pp   = create_graphic_plot( axes_0   , axes_color    , axes_style   , axes_line   , axes_mark   );
body_pp   = create_graphic_plot( body_0   , body_color    , body_style   , body_line   , body_mark  );

tt = title( tstr(1,:) );

% Title

set(tt,'FontName','Courier New');
set(tt,'FontSize',12);

% Figure proprieties

grid on
axis equal


xlim( [px_min px_max] );
ylim( [py_min py_max] );
zlim( [pz_min pz_max] );

xlabel('x [m]')
ylabel('y [m]')
zlabel('z [m]')

drawnow

%% Run the animation

disp('Press any key to animate')
pause

disp('Running animation...')

for k=1:N
    
        % Update title
    
            set(tt,'String',tstr(k,:));
        
        % Update trail
            %update_trail_plot( trail_pp , trail , k  );
            
        % Update graphics
            update_graphic_plot( target_pp , target_0 , k );
           %update_graphic_plot( com_pp    , com_0    , k );
            update_graphic_plot( axes_pp   , axes_0   , k );
            update_graphic_plot( body_pp   , body_0   , k );
            
        pause(0.001);
        

end

end

