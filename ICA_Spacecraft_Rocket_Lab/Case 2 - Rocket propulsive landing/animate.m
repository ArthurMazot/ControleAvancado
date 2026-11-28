function animate( t , p , q , pr , qr , la , v , u )
%ANIMATE_VEHICLE Summary of this function goes here
%   Detailed explanation goes here

%% Animation period

N = length( t );

%% Plot Limits

px_max = 25;
px_min = -25;

py_max = 25;
py_min = -25;

pz_max = 30;
pz_min = -40;

%% Graphics construction

% Graphics arrays structure:
%
% { samples , objects } ( coordinates , points )
%
% Sufixes
% _0 -> global frame
% _1 -> local vehicle frame

ax = 10;

a = 1.85;
b = 14;
c = 1;
d = 24;
e = 5;
f = 12;
g  = 15;
g2 = 24;

h = 20.56;

nn = 9;

ang  = linspace(0,2*pi,nn);
ang2 = linspace(0,2*pi,25);

barge_1{1} = [ g*sin(ang2)
               g*cos(ang2)
              -h*(0*ang2+1)  ];
          
barge_1{2} = [ g2*sin(ang2)
               g2*cos(ang2)
              -h*(0*ang2+1)  ]; 
          
body_1{1} = [ a*sin(ang)
              a*cos(ang)
             (-b-c)*(0*ang+1) ]; 
               
body_1{2} = [ a*sin(ang)
              a*cos(ang)
              -b*(0*ang+1)   ];
          
body_1{3} = [ a*sin(ang)
              a*cos(ang)
              d*(0*ang+1)    ]; 
          
body_1{4} = [ a*sin(ang)
              a*cos(ang)
              (d+e)*(0*ang+1)    ];  

aux = kron( ones(1,ceil(nn/2)) , [-(b+c) (d+e) (d+e) -(b+c)] );

body_1{5} = [ kron( a*sin(ang) , [1 1] )
              kron( a*cos(ang) , [1 1] )
              aux(:,1:2*nn) ]; 

legs_2{1} = [ -a*sqrt(2)/2  -a           -a*sqrt(2)/2
              -a*sqrt(2)/2   0            a*sqrt(2)/2 
              (-b-c)         (-b-c+f)    (-b-c)       ]; 
          
legs_2{2} = [  a*sqrt(2)/2   a           a*sqrt(2)/2
               a*sqrt(2)/2   0          -a*sqrt(2)/2 
              (-b-c)        (-b-c+f)     (-b-c)       ]; 
                    
   
legs_2{3} = [ -a*sqrt(2)/2   0            a*sqrt(2)/2 
              -a*sqrt(2)/2  -a           -a*sqrt(2)/2
              (-b-c)         (-b-c+f)    (-b-c)       ]; 
          
legs_2{4} = [  a*sqrt(2)/2   0          -a*sqrt(2)/2 
               a*sqrt(2)/2   a           a*sqrt(2)/2
              (-b-c)        (-b-c+f)     (-b-c)       ];          
          
legs_center = [ -a*sqrt(2)/2  a*sqrt(2)/2   0            0 
                 0            0            -a*sqrt(2)/2  a*sqrt(2)/2
                (-b-c)        (-b-c)       (-b-c)        (-b-c)      ];          
com_1{1}  = [  0 
               0  
               0  ]; 
                    
axes_1{1} = [ 0  ax 
              0  0
              0  0 ];
    
axes_1{2} = [ 0  0 
              0  ax
              0  0 ];
              
axes_1{3} = [ 0  0 
              0  0
              0  ax ];
          
fire_1{1} = [   0       0
                0       0
                (-b-c)  (-b-c)-6 ];

target_1{1} = [ 0  ax 
                0  0
                0  0 ];
    
target_1{2} = [ 0  0 
                0  ax
                0  0 ];
              
target_1{3} = [ 0  0 
                0  0
                0  ax ]; 
            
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
body_color = [ 0  0  0    
               0  0  0
               0  0  0
               0  0  0 
               0  0  0 ];
 
body_style = '-';
body_line  = 1;
body_mark  = 1;

            % R  G  B   
com_color = [ 0  0  0 ];


              % R  G  B   
legs_color = [ 0  0  0    
               0  0  0
               0  0  0
               0  0  0 ];
 
legs_style = '-';
legs_line  = 2;
legs_mark  = 1;


              % R  G  B   
barge_color = [ 0  0  0 
                0  0  0 ];
 
barge_style = '-';
barge_line  = 2;
barge_mark  = 1;


              % R  G  B   
fire_color = [ 1   0  0.2 ];
 
fire_style = 'p-';
fire_line  = 10;
fire_mark  = 10;

            % R  G  B   
com_color = [ 0  0  0 ];
 
com_style = '.';
com_line  = 1;
com_mark  = 40;

trail_color = [0   0   0];

            % R  G  B   
trail_com_color = [ 0  0  0 ];
 
trail_com_style = '.';
trail_com_line  = 1;
trail_com_mark  = 20;

% R  G  B   
target_color = [ 0  0  1    % x = blue
                 1  0  0    % y = red
                 0  1  0 ]; % z = green
  
target_style = '--';
target_line  = 1;
target_mark  = 1;

%% Global frame transformations

com_0    = cell(1,N);
body_0   = cell(1,N);
legs_0   = cell(1,N);
axes_0   = cell(1,N);
barge_0  = cell(1,N);
fire_0   = cell(1,N);
target_0 = cell(1,N);

tstr = repmat([' '],N,1);

disp('Pre-rendering graphics...')

for k=1:N
        

        str = sprintf(['time = ' num2str(t(k), '%3.1f') ' s' '\n' 'speed = ' num2str(3.6*xnorm(v(:,k)), '%3.0f') ' km/h' '\n' 'altitude = ' num2str(1e-3*p(3,k),'%3.2f') ' km']);
        tstr(k,1:length(str))=str;
               
        % Rotate/Translate Graphics
        
        com_0{k}    = transrot_graphic( com_1  , q(:,k)  , p(:,k)  );
        axes_0{k}   = transrot_graphic( axes_1 , q(:,k)   );
        body_0{k}   = transrot_graphic( body_1 , q(:,k)   );
                
        fire_0{k}   = transrot_graphic( fire_1 , q(:,k)   );
        
        barge_0{k}   = transrot_graphic( barge_1 , [1;0;0;0] , -p(:,k)  );
        
        legs_1      = transrot_graphic_special( legs_2 , la(:,k) , legs_center );
        legs_0{k}   = transrot_graphic( legs_1 , q(:,k) );
        
        target_0{k} = transrot_graphic( target_1 , qr(:,k) );
        
        % Trails
        
        trail(:,k) = p(:,k);
end
        

%% Plots creation

figure

set(gcf,'Position',[ -2   47   1016   615]);

subplot(1,2,1)
com_pp   = create_graphic_plot( com_0 , trail_com_color     , trail_com_style    , trail_com_line    , trail_com_mark    );
trail_pp = create_trail_plot( trail , trail_color  );
hold on
plot3(0,0,0,'ko','Markersize',8);

tt = title( tstr(1,:) );

set(tt,'FontName','Courier New');
set(tt,'FontSize',12);

% Figure proprieties

grid on
axis equal

xlabel('x [m]')
ylabel('y [m]')
zlabel('z [m]')

xlim( [min([p(1,:) 0])-500 max([p(1,:) 0])+500] );
ylim( [min([p(2,:) 0]) max([p(2,:) 0])+500] );
zlim( [0 max(p(3,:))] );

origin{1}{1} = [0;0;0];

subplot(1,2,2)

target_pp = create_graphic_plot( target_0 , target_color  , target_style , target_line , target_mark  );
barge_pp  = create_graphic_plot( barge_0   , barge_color    , barge_style   , barge_line   , barge_mark   );
create_graphic_plot( origin   , com_color     , com_style    , com_line    , com_mark    );
axes_pp   = create_graphic_plot( axes_0   , axes_color    , axes_style   , axes_line   , axes_mark   );
body_pp   = create_graphic_plot( body_0   , body_color    , body_style   , body_line   , body_mark  );
legs_pp   = create_graphic_plot( legs_0   , legs_color    , legs_style   , legs_line   , legs_mark  );
fire_pp   = create_graphic_plot( fire_0   , fire_color    , fire_style   , fire_line   , fire_mark  );

grid on
axis equal
axis off

xlim( [px_min px_max] );
ylim( [py_min py_max] );
zlim( [pz_min pz_max] );

xlabel('x [m]')
ylabel('y [m]')
zlabel('z [m]')

zoom(1.7)

set( fire_pp , 'Linestyle' , 'none' , 'Marker' , 'none' );
drawnow

%% Run the animation

disp('Press any key to animate')
pause

disp('Running animation...')

for k=1:N
    
        % Update title
    
            set(tt,'String',tstr(k,:));
        
        % Update trail
            update_trail_plot( trail_pp , trail , k  );
            update_graphic_plot( com_pp , com_0 , k  );
            
        % Update graphics
            update_graphic_plot( target_pp , target_0 , k );
            update_graphic_plot( barge_pp  , barge_0  , k );
            update_graphic_plot( axes_pp   , axes_0   , k );
            update_graphic_plot( body_pp   , body_0   , k );
            update_graphic_plot( legs_pp   , legs_0   , k );
    
            if u(4,k)==0 || k==N
                set( fire_pp , 'Linestyle' , 'none' , 'Marker' , 'none' );
                set( fire_pp , 'Linestyle' , 'none' , 'Marker' , 'none' );
            else
                set( fire_pp , 'Linestyle' , fire_style(2) , 'Marker' , fire_style(1) );
            end
            update_graphic_plot( fire_pp   , fire_0   , k );
            
        pause(0.001);

end

end

