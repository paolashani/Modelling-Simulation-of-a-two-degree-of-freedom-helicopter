Bp=0.8 
Jeqp=0.0384 
Jeqy=0.0432 
mheli=1.4 
lcm=0.186 
By=0.318 
Kpp=0.2 
Kpy=0.0068 
Kyp=0.0219 
Kyy=0.072 
g=9.81 
Am=[0 0 1 0;0 0 0 1;0 0 -(Bp/(Jeqp+mheli*lcm*2)) 0;0 0 0 
(By/(Jeqy+mheli*lcm*2))] 
Bm=[0 0;0 0;Kpp/(Jeqp+mheli*lcm*2) Kpy/(Jeqp+mheli*lcm*2);Kyp/(Jeqy+mheli*lcm*2) 
Kyy/(Jeqy+mheli*lcm*2)] 
Cm=[1 0 0 0;0 1 0 0] 
Dm=[0 0;0 0] 
sys=ss(Am,Bm,Cm,Dm) 
t=0:0.1:100;  
u = [ones(size(t)); ones(size(t))];  
lsim(sys,u,t);  
r=pole(sys) 
