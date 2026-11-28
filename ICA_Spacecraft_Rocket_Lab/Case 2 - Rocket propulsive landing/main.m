clc
clear all
close all

% Quaternion Based Control for Propulsive Rocket Landing
%
% Developed by Prof Dr. Rafael Castro
% PUCRS - Escola Politécnica

% Description of this work------------------------------------------------

% Your task is to design a torque control law inside 'orientation_control.m'
% such that the rocket orientation quaternion "q(t)" tracks the reference
% orientation "qr(t)" supplied by the position controller, which is 
% already completely programmed in 'position_control.m'. 
% Our final goal is to ensure that the rocket lands smoothly on the target 
% area with minimal lateral deviation and vertical speed.

% ------------------------------------------------------------------------

%% Include Libraries

% Quaternion math package
addpath('qlib');

% 3D animation package
addpath('anim');

%% System Parameters

% Control sampling time
T = 0.001; % s

% Rocket inertia matrix
J = diag( [3 3 1] )*1e6; % kg m^2

% Rocket mass
m = 22e3;
M = m*eye(3); % kg

% Gravity acceleration
g = 9.81; % m/s^2

% Legs opening rate
w_lg = 2; % rad/s

% Legs opening amplitude
amp_lg = (115*pi/180); % rad

% Maximum control torque
torque_max = 2e6; % Nm

% Maximum engine thrust
thrust_max = 460e3; % N

%% Use this space to design your controller





%% Initial Conditions

v_init = 260; % m/s

dz_init = 5700; % m
dy_init = 4200; % m
dx_init = 250;  % m

wx_init = 0.03; % rad/s

ang_init = 60*(pi/180); % rad

%% Simulation Data

% Simulation time
ttotal = 50; % s

% Simulation step size
Ts = 1e-4; % s

% Simulation samples
N = round(ttotal/Ts);

% Pre-allocations
u  = zeros(5,N);
q  = zeros(4,N);
w  = zeros(3,N);
p  = zeros(3,N);
v  = zeros(3,N);
pr = zeros(3,N);
qr = zeros(4,N);
lg = zeros(1,N);
t  = Ts*(0:(N-1));

q(:,1) = aa2q( ang_init , [1 0 0]' );
w(:,1) = [-wx_init 0 0]';
p(:,1) = [dx_init -dy_init dz_init]';
v(:,1) = v_init*[0 sin(ang_init) -cos(ang_init)]';

%% Simulation main loop

disp('Running simulation...')
for i=1:N
       
   % Control Law
   if rem( t(i) , T ) == 0
       
      [u(4,i),u(5,i),qr(:,i)] = position_control( t(:,i) , q(:,i) , w(:,i) , p(:,i) , v(:,i) , m , g );
        
      u(4,i) = sat( u(4,i) , 0 , thrust_max );
      u(5,i) = sat( u(5,i) , 0 , 1 );
       
      [ u(1:3,i) ] = orientation_control( q(:,i) , w(:,i) , qr(:,i) );
      
      u(1:3,i) = sat( u(1:3,i) , -torque_max*[1 1 1]' , torque_max*[1 1 1]' );

   else
      u(:,i)  = u(:,i-1);
      qr(:,i) = qr(:,i-1);
   end
   
   % Plant Dynamics
   if i<N    
      [dq,dw,dp,dv,dlg]  = rocket_sys( q(:,i) , w(:,i) , p(:,i) , v(:,i) , lg(:,i) , u(:,i) , J , M , g , w_lg , amp_lg );
      q(:,i+1)  = qnormalize(Ts*dq + q(:,i));
      w(:,i+1)  = Ts*dw + w(:,i);  
      p(:,i+1)  = Ts*dp + p(:,i);      
      v(:,i+1)  = Ts*dv + v(:,i);
      lg(:,i+1) = Ts*dlg + lg(:,i);  
      
      if p(3,i+1) <0
          disp(['Touchdown at ' num2str(t(i),'%3.1f') ' s']);
          disp(['Final speed is ' num2str(norm(v(:,i)),'%3.1f') ' m/s']);
          disp(['Target distance is ' num2str(norm(p(1:2,i)),'%3.1f') ' m']);
          break
      end
          
   end
   
end

N = i;

%% Data Plots

figure
subplot(3,2,1)
hold on
plot(t(1:N),qr(4,1:N),'g--')
plot(t(1:N),qr(3,1:N),'r--')
plot(t(1:N),qr(2,1:N),'b--')
plot(t(1:N),q(4,1:N),'g')
plot(t(1:N),q(3,1:N),'r')
plot(t(1:N),q(2,1:N),'b')
grid on
xlabel('t')
ylabel('Quaternion [-]')

subplot(3,2,2)
hold on
plot(t(1:N),p(3,1:N),'g')
plot(t(1:N),p(2,1:N),'r')
plot(t(1:N),p(1,1:N),'b')
grid on
xlabel('t')
ylabel('Position [m]')

subplot(3,2,3)
hold on
plot(t(1:N),w(3,1:N),'g')
plot(t(1:N),w(2,1:N),'r')
plot(t(1:N),w(1,1:N),'b')
grid on
xlabel('t')
ylabel('Rotation [rad/s]')

subplot(3,2,4)
hold on
plot(t(1:N),v(3,1:N),'g')
plot(t(1:N),v(2,1:N),'r')
plot(t(1:N),v(1,1:N),'b')
grid on
xlabel('t')
ylabel('Velocity [m/s]')

subplot(3,2,5)
hold on
plot(t(1:N),1e-6*u(3,1:N),'g')
plot(t(1:N),1e-6*u(2,1:N),'r')
plot(t(1:N),1e-6*u(1,1:N),'b')
grid on
xlabel('t')
ylabel('Input Torque [MNm]')

subplot(3,2,6)
hold on
plot(t(1:N),1e-6*u(4,1:N),'k')
grid on
xlabel('t')
ylabel('Input Thurst [MN]')

set(gcf,'Position',[ -2   47   1016   615]);

%% 3D Animation
    
ns = 180;

animate( t(:,1:ns:N) , p(:,1:ns:N)  , q(:,1:ns:N) , pr(:,1:ns:N) , qr(:,1:ns:N) , lg(:,1:ns:N) , v(:,1:ns:N) , u(:,1:ns:N) );

