clc
clear all
close all

% Spacecraft Simulation Script
%
% Developed by Prof Dr. Rafael Castro
% PUCRS - Escola Politécnica


%% Include Libraries

% Quaternion math package
addpath('qlib');

% 3D animation package
addpath('anim');

%% System Parameters

% Control sampling time
T = 0.001; % s

% Physical parameters of the spacecraft system

J = diag( [2 4 3] )*1e4;

%% Control Design

A = [0 1/2
     0  0 ];

B = [       0
     inv(max(eig(J)))];
 
ta = 2;

global K
K = acker(A, B, [-6/ta -6/ta]);

%% Simulation Data

% Simulation time
ttotal = 30; % s

% Simulation step size
Ts = 1e-4; % s

% Simulation samples
N = round(ttotal/Ts);

% Pré-alocações
u  = zeros(3,N);
q  = zeros(4,N);
qr = zeros(4,N);
w  = zeros(3,N);
p  = zeros(3,N);
pr = zeros(3,N);
v  = zeros(3,N);
t  = Ts*(0:(N-1));

% Initial conditions
q(:,1) = [1 0 0 0]';
w(:,1) = [1 1 1]';

qr = qeye*ones(1,N);

%% Simulation main loop

disp('Running simulation...')
for i=1:N
    
   % Reference Attitude
   
   if t(i)>=0 && t(i)<5
      qr(:,i) = ea2q( (pi/180)*[0 0 0]' );
   elseif t(i)>=5 && t(i)<10 
      qr(:,i) = ea2q( (pi/180)*[90 0 0]' );
   elseif t(i)>=10 && t(i)<15 
      qr(:,i) = ea2q( (pi/180)*[90 180 0]' );   
   elseif t(i)>=15 && t(i)<20 
      qr(:,i) = ea2q( (pi/180)*[130 -100 45]' );   
   elseif t(i)>=20 && t(i)<25 
      qr(:,i) = ea2q( (pi/180)*[-130 80 -60]' ); 
   elseif t(i)>=25 
       qr(:,i) = ea2q( (pi/180)*[0 0 0]' );
   end
   
   % Control Law
   if rem( t(i) , T ) == 0
      u(:,i) = control(t(i),q(:,i),qr(:,i),w(:,i));
      %u(:,i) = 0*sat( u(:,i) , -2e5*[1 1 1]' , 2e5*[1 1 1]' );
   else
      u(:,i) = u(:,i-1);
   end
   
   % Plant Dynamics
   if i<N    
      [dq,dw]  = spacecraft_sys( q(:,i) , w(:,i) , u(:,i) , J );
      dp = v(:,i);
      dv = [0;0;0];
      q(:,i+1) = qnormalize(Ts*dq + q(:,i));
      w(:,i+1) = Ts*dw + w(:,i);
      p(:,i+1) = Ts*dp + p(:,i);
      v(:,i+1) = Ts*dv + v(:,i);
   end

end

%% Plotagem

qe = qtimes( qconj(qr) , q );

figure
subplot(3,1,1)
hold on
plot(t,qe(4,:),'g')
plot(t,qe(3,:),'r')
plot(t,qe(2,:),'b')
grid on
xlabel('t')
ylabel('Error Quaternion [-]')

subplot(3,1,2)
hold on
plot(t,w(3,:),'g')
plot(t,w(2,:),'r')
plot(t,w(1,:),'b')
grid on
xlabel('t')
ylabel('Rotation [rad/s]')

subplot(3,1,3)
hold on
plot(t,u(3,:),'g')
plot(t,u(2,:),'r')
plot(t,u(1,:),'b')
grid on
xlabel('t')
ylabel('Input Torque [Nm]')

set(gcf,'Position',[636    58   386   615]);

%% Animação

skip = 200;

animate( t(:,1:skip:N) , p(:,1:skip:N)  , q(:,1:skip:N) , pr(:,1:skip:N) , qr(:,1:skip:N) );