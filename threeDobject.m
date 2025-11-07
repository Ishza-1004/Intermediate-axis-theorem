% Ishfaq zahoor Bhat  Dated 12/20/2022
%  3D object motion (Cell Phone Model) 
close all;clc;clear all;
%% Simulation duration and speed 
tend=60;
%    tend=10;  % for half revolution
speed=1;
tspan=[0,tend];
t=linspace(0,tend,10000);                            
%% Parameters 
% moment of inertia in global frame
I0=[1 0 0;
    0 2 0;
    0 0 0.5];

%I0=diag([.0012  .0164  .0175])

   %I0=[1 0 0; 0 1 0; 0 0 2];
p.I0=I0;

%% Initial condition 
w0=[1; .001; 0];      % angular velocity
 % w0 = [.01; 1; 0];
% w0=[0; 0.1; 0.51];     % axisymmetric
R0=[1 0 0;             % assuming body primed axes and global axes coincide 
    0 1 0;
    0 0 1];
z0  = [w0;R0( :,1);R0( :,2);R0( :,3)]; 
%% Solving using  ode45 
rhs=@(t,z)myrhs(t,z,p);
small=1e-10;
options=odeset('AbsTol',small,'RelTol',small);
solution=ode45(rhs, tspan, z0, options);
t=linspace(0,tend,10000);
z=deval(solution,t);

%% Animation
tic
t_=0;
figure(3)
% set(gcf,'position',[680   247   729   731],'PaperPositionMode','auto','Color','w');
set(gcf,'units','pixels','position',[680   247   729   731],'PaperPositionMode','auto','Color','w');
hold on;
box on;

i=[1;0;0];j=[0;1;0];k=[0;0;1];    % global axes
% ploti_=plot3([0,1],[0 0],[0,0],'-k','LineWidth',2);  % body x axes        
% plotj_=plot3([0,0],[0 1],[0,0],'-m','LineWidth',2);  % body y axes   
% plotk_=plot3([0,0],[0 0],[0,1],'-b','LineWidth',2);  % body z axes
% 
% ploti_path=plot3([0,0],[0 0],[0,1],'.k');  % body z axes
% plotj_path=plot3([0,0],[0 0],[0,1],'.m');  % body z axes
% plotk_path=plot3([0,0],[0 0],[0,1],'.b');  % body z axes
%% edges of body
% A0=[-2;.1;-1];  B0=[2;.1;-1];  C0=[2;.1;1];  D0=[-2;.1;1];
% E0=[-2;-.1;-1]; F0=[2;-.1;-1]; G0=[2;-.1;1]; H0=[-2;-.1;1];

A0=[-1;.1;-2];  B0=[1;.1;-2];  C0=[1;.1;2];  D0=[-1;.1;2];
E0=[-1;-.1;-2]; F0=[1;-.1;-2]; G0=[1;-.1;2]; H0=[-1;-.1;2];

plotAB=plot3([A0(1),B0(1)],[A0(2),B0(2)],[A0(3),B0(3)],'-b','LineWidth',2);  % body x axes 
plotBC=plot3([B0(1),C0(1)],[B0(2),C0(2)],[B0(3),C0(3)],'-b','LineWidth',2);
plotCD=plot3([C0(1),D0(1)],[C0(2),D0(2)],[C0(3),D0(3)],'-b','LineWidth',2);
plotDA=plot3([D0(1),A0(1)],[D0(2),A0(2)],[D0(3),A0(3)],'-b','LineWidth',2);
plotEF=plot3([E0(1),F0(1)],[E0(2),F0(2)],[E0(3),F0(3)],'-r','LineWidth',2);
plotFG=plot3([F0(1),G0(1)],[F0(2),G0(2)],[F0(3),G0(3)],'-r','LineWidth',2);
plotGH=plot3([G0(1),H0(1)],[G0(2),H0(2)],[G0(3),H0(3)],'-r','LineWidth',2);
plotHE=plot3([H0(1),E0(1)],[H0(2),E0(2)],[H0(3),E0(3)],'-r','LineWidth',2);

plotAE=plot3([A0(1),E0(1)],[A0(2),E0(2)],[A0(3),E0(3)],'-m','LineWidth',2); 
plotBF=plot3([B0(1),F0(1)],[B0(2),F0(2)],[B0(3),F0(3)],'-m','LineWidth',2);
plotCG=plot3([C0(1),G0(1)],[C0(2),G0(2)],[C0(3),G0(3)],'-m','LineWidth',2);
plotDH=plot3([D0(1),H0(1)],[D0(2),H0(2)],[D0(3),H0(3)],'-m','LineWidth',2);


FaceABCD=fill3([A0(1); B0(1); C0(1); D0(1)],[A0(2); B0(2); C0(2); D0(2)],[A0(3);B0(3); C0(3); D0(3)],[0 ,0 ,1]);
FaceEFGH=fill3([E0(1); F0(1); G0(1); H0(1)],[E0(2); F0(2); G0(2); H0(2)],[E0(3);F0(3); G0(3); H0(3)],[1 ,0 ,0]);
FaceABFE=fill3([A0(1); B0(1); F0(1); E0(1)],[A0(2); B0(2); F0(2); E0(2)],[A0(3);B0(3); F0(3); E0(3)],[0 ,0 ,0]);
FaceBCGF=fill3([B0(1); C0(1); G0(1); F0(1)],[B0(2); C0(2); G0(2); F0(2)],[B0(3);C0(3); G0(3); F0(3)],[0 ,0 ,0]);
FaceCDHG=fill3([C0(1); D0(1); H0(1); G0(1)],[C0(2); D0(2); H0(2); G0(2)],[C0(3);D0(3); H0(3); G0(3)],[0 ,0 ,0]);
FaceDAEH=fill3([D0(1); A0(1); E0(1); H0(1)],[D0(2); A0(2); E0(2); H0(2)],[D0(3);A0(3); E0(3); H0(3)],[0 ,0 ,0]);

%% writing my name
IA0=[-0.8;0.1;0.5]; IB0=[-0.5;0.1;0.5]; ID0=[-0.8;0.1;-0.5]; IC0=[-0.5;0.1;-0.5];
FaceIABCD=fill3([IA0(1); IB0(1); IC0(1); ID0(1)],[IA0(2); IB0(2); IC0(2); ID0(2)],[IA0(3);IB0(3); IC0(3); ID0(3)],[1 ,1,1]);
%writing S
SA0=[-0.3;0.1;-0.5]; SB0=[0.7;0.1;-0.5]; SC0=[0.7;0.1;-0.2]; SD0=[-0.0;0.1;-0.2];SE0=[0.7;0.1;0.1]; SF0=[0.7;0.1;0.5];
SG0=[-0.3;0.1;0.5]; SH0=[-0.3;0.1;0.2];SI0=[0.4;0.1;0.2]; SJ0=[-0.3;0.1;-0.1];
FaceSABCDEFGHIJ=fill3([SA0(1); SB0(1); SC0(1); SD0(1);SE0(1);SF0(1);SG0(1);SH0(1);SI0(1);SJ0(1)],[SA0(2); SB0(2); SC0(2); SD0(2);SE0(2);SF0(2);SG0(2);SH0(2);SI0(2);SJ0(2)],[SA0(3);SB0(3); SC0(3); SD0(3);SE0(3);SF0(3);SG0(3);SH0(3);SI0(3);SJ0(3)],[1 ,1,1]);

plotO=plot3(0,0,0,'.r','MarkerSize',20);

% ploti_path=plot3(1,0,0,'-r');
xlabel('x(m)')
ylabel('y(m)')
zlabel('z(m)')
title('Flipping of Cell phone in zero gravity')
axis equal
axis([-2-1 2+1 -2-1 2+1 -2-1 2+1]);
 text(-1,2.2,2.5,'By:Ishfaq Zahoor bhat(21/12/2022)','FontSize',15)
% i_=[1;0;0];
% j_=0;
% k_=0;
% % axis([xmin xmax ymin ymax]);
grid on
grid minor
s=1;

%% Create & open video writer
vw = VideoWriter('animation_point_3','MPEG-4');
% vw.Quality = 100;
vw.FrameRate = 20;
open(vw);
while speed*toc<tend
 
z=deval(solution,t_);
% w=z(1:3);
R1=z(4:6);% first column of R
R2=z(7:9);% first column of R
R3=z(10:12);% first column of R
R=[R1 R2 R3];
I=R*I0*R';
%% potions of corner points
A=R*A0; B=R*B0; C=R*C0; D=R*D0; E=R*E0; F=R*F0; 
G=R*G0; H=R*H0; 

% for witing I
IA=R*IA0; IB=R*IB0; IC=R*IC0; ID=R*ID0; 
% for writing S
SA=R*SA0; SB=R*SB0; SC=R*SC0; SD=R*SD0;SE=R*SE0; SF=R*SF0; SG=R*SG0; SH=R*SH0;SI=R*SI0; SJ=R*SJ0; 

%% position of i_ j_ k_ ends
i_=R*i;
j_=R*j;
k_=R*k;

ix_(s)=i_(1);
iy_(s)=i_(2);
iz_(s)=i_(3);

jx_(s)=j_(1);
jy_(s)=j_(2);
jz_(s)=j_(3);

kx_(s)=k_(1);
ky_(s)=k_(2);
kz_(s)=k_(3);

%% plotting path of tips of body unit vectors
% ploti_path.XData=ix_;
% ploti_path.YData=iy_;
% ploti_path.ZData=iz_;
% 
% plotj_path.XData=jx_;
% plotj_path.YData=jy_;
% plotj_path.ZData=jz_;
% 
% plotk_path.XData=kx_;
% plotk_path.YData=ky_;
% plotk_path.ZData=kz_;

%%

% ploti_.XData=[0,i_(1)];
% ploti_.YData=[0,i_(2)];
% ploti_.ZData=[0,i_(3)];
% 
% plotj_.XData=[0,j_(1)];
% plotj_.YData=[0,j_(2)];
% plotj_.ZData=[0,j_(3)];
% 
% plotk_.XData=[0,k_(1)];
% plotk_.YData=[0,k_(2)];
% plotk_.ZData=[0,k_(3)];
%% plotting edges of body
plotAB.XData=[A(1),B(1)];plotAB.YData=[A(2),B(2)];plotAB.ZData=[A(3),B(3)];
plotBC.XData=[B(1),C(1)];plotBC.YData=[B(2),C(2)];plotBC.ZData=[B(3),C(3)];
plotCD.XData=[C(1),D(1)];plotCD.YData=[C(2),D(2)];plotCD.ZData=[C(3),D(3)];
plotDA.XData=[D(1),A(1)];plotDA.YData=[D(2),A(2)];plotDA.ZData=[D(3),A(3)];
plotEF.XData=[E(1),F(1)];plotEF.YData=[E(2),F(2)];plotEF.ZData=[E(3),F(3)];
plotFG.XData=[F(1),G(1)];plotFG.YData=[F(2),G(2)];plotFG.ZData=[F(3),G(3)];
plotGH.XData=[G(1),H(1)];plotGH.YData=[G(2),H(2)];plotGH.ZData=[G(3),H(3)];
plotHE.XData=[H(1),E(1)];plotHE.YData=[H(2),E(2)];plotHE.ZData=[H(3),E(3)];

plotAE.XData=[A(1),E(1)];plotAE.YData=[A(2),E(2)];plotAE.ZData=[A(3),E(3)];
plotBF.XData=[B(1),F(1)];plotBF.YData=[B(2),F(2)];plotBF.ZData=[B(3),F(3)];
plotCG.XData=[C(1),G(1)];plotCG.YData=[C(2),G(2)];plotCG.ZData=[C(3),G(3)];
plotDH.XData=[D(1),H(1)];plotDH.YData=[D(2),H(2)];plotDH.ZData=[D(3),H(3)];

FaceABCD.XData=[A(1); B(1); C(1); D(1)];
FaceABCD.YData=[A(2); B(2); C(2); D(2)];
FaceABCD.ZData=[A(3); B(3); C(3); D(3)];

FaceEFGH.XData=[E(1); F(1); G(1); H(1)];
FaceEFGH.YData=[E(2); F(2); G(2); H(2)];
FaceEFGH.ZData=[E(3); F(3); G(3); H(3)];

FaceABFE.XData=[A(1); B(1); F(1); E(1)];
FaceABFE.YData=[A(2); B(2); F(2); E(2)];
FaceABFE.ZData=[A(3); B(3); F(3); E(3)];

FaceBCGF.XData=[B(1); C(1); G(1); F(1)];
FaceBCGF.YData=[B(2); C(2); G(2); F(2)];
FaceBCGF.ZData=[B(3); C(3); G(3); F(3)];


FaceCDHG.XData=[C(1); D(1); H(1); G(1)];
FaceCDHG.YData=[C(2); D(2); H(2); G(2)];
FaceCDHG.ZData=[C(3); D(3); H(3); G(3)];

FaceDAEH.XData=[D(1); A(1); E(1); H(1)];
FaceDAEH.YData=[D(2); A(2); E(2); H(2)];
FaceDAEH.ZData=[D(3); A(3); E(3); H(3)];
%% writing I 
FaceIABCD.XData=[IA(1); IB(1); IC(1); ID(1)];
FaceIABCD.YData=[IA(2); IB(2); IC(2); ID(2)];
FaceIABCD.ZData=[IA(3); IB(3); IC(3); ID(3)];
%%  writing S
FaceSABCDEFGHIJ.XData=[SA(1); SB(1); SC(1); SD(1);SE(1); SE(1); SF(1); SG(1);SH(1); SI(1); SJ(1)];
FaceSABCDEFGHIJ.YData=[SA(2); SB(2); SC(2); SD(2);SE(2); SE(2); SF(2); SG(2);SH(2); SI(2); SJ(2)];
FaceSABCDEFGHIJ.ZData=[SA(3); SB(3); SC(3); SD(3);SE(3); SE(3); SF(3); SG(3);SH(3); SI(3); SJ(3)];

%     % Write each frame to video
    frame = getframe(gcf);
    writeVideo(vw, frame);
    drawnow;
    t_=toc*speed;
    s=s+1;
   
end

close(vw);

function zdot=myrhs(t,z,p)
I0=p.I0;
w=z(1:3);
R1=z(4:6);          % first column of R
R2=z(7:9);          % first column of R
R3=z(10:12);        % first column of R
R=[R1 R2 R3];
I=R*I0*R';          % inertia tensor components in base frame 
wdot=-inv(I)*cross(w,I*w);  % for zero torque EOM reduces to this
wskew=[0 -w(3) w(2);        % skew smytric matrix corresponding to w vector
       w(3) 0 -w(1);
       -w(2) w(1) 0];

Rdot=wskew*R;          % By def of R and Rdot
zdot=[wdot;Rdot(:,1);Rdot(:,2);Rdot(:,3)];
end
