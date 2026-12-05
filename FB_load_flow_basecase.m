function [vbp, P, Q, nob,MVAb] = FB_load_flow_basecase(System_ID)
% clear;
% clc;
[loadbus,linedata,DGdata,MVAb,KVb]=FB_system_Data(System_ID);
%% 
br=length(linedata);
nob=length(loadbus);
nDG=length(DGdata(:,1));
%% 
Load_factor=1;
DG_penteration=1;
Zb=(KVb^2)/MVAb;
% P_base_case=sum(loadbus(:,2));
% Q_base_case=sum(loadbus(:,3));
for i=1:nob
    P(i,1)=Load_factor*(loadbus(i,2)/(1000*MVAb));
    Q(i,1)=Load_factor*(loadbus(i,3)/(1000*MVAb));
end
%%               DG data
sum_ptotal=sum(loadbus(:,2)/(1000*MVAb));
sum_Qtotal=sum(loadbus(:,3)/(1000*MVAb));
for i=1:nDG
DG_loc_1(i)=DGdata(i,1);
% P(DG_loc_1(i),1)=P(DG_loc_1(i),1)-DG_penteration*DGdata(i,2)/(1000*MVAb);
% Q(DG_loc_1(i),1)=Q(DG_loc_1(i),1)-DG_penteration*DGdata(i,3)/(1000*MVAb);

% P(DG_loc_1(i),1)=P(DG_loc_1(i),1)-DG_penteration*sum_ptotal/nDG;
% Q(DG_loc_1(i),1)=Q(DG_loc_1(i),1)-DG_penteration*sum_Qtotal/nDG;
end
%%
for i=1:br
    R(i,1)=(linedata(i,4))/Zb;
    X(i,1)=(linedata(i,5))/Zb;
end
R;X;P;Q;
%%%%%%%%%%%%%%%%%%%%%%to know end node%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
C=zeros(br,nob);
for  i=1:br  %%%%%%%for all branch no
    a=linedata(i,2); %%%%%% sending bus
    b=linedata(i,3); %%%%%% reciving bus
    for  j=1:nob
         if a==j
             C(i,j)=1;
         end
         if b==j
             C(i,j)=2;
         end
    end
end
C;
e=1;
for i=1:nob
    d=0;
    for j=1:br
        if C(j,i)==1
            d=1;
        end
    end
    if d==0
        endnode(e,1)=i;
        e=e+1;
    end
end
endnode;
%%%%%%%%%%%%%%%%%%%%%%%%know path for each endnode%%%%%%%%%%%%%%%%%%%%%%%%%
h=length(endnode);
for j=1:h
    e=2;
    f=endnode(j,1); %%%%%%%store no endnode
    for s=1:nob
        if (f~=1)
            k=1;
            for i=1:br
                if ((C(i,f)==2)&&(k==1))
                    f=i;
                    k=2;
                end
            end
                k=1;
                for i=1:nob
                    if ((C(f,i)==1)&&(k==1))
                        f=i;
                        g(j,e)=i;
                        e=e+1;
                        k=3;
                    end
                end
            end
        end
end
for i=1:h
    g(i,1)=endnode(i,1);
end
g;
w=length(g(1,:));
for i=1:h
    j=1;
    for k=1:nob
        for t=1:w
            if g(i,t)==k
                g(i,t)=g(i,j);
                g(i,j)=k;
                j=j+1;
            end
        end
    end
end
g;
for k=1:br
    e=1;
    for i=1:h
        for j=1:w-1
            if (g(i,j)==k) 
                if g(i,j+1)~=0
                    srn(k,e)=g(i,j+1);            
                    e=e+1;
                else
                    srn(k,1)=0;
                end
             end
        end
    end
end
srn;
for i=1:br-1
    for j=h:-1:1
        for k=j:-1:2
            if srn(i,j)==srn(i,k-1)
                srn(i,j)=0;
            end
        end
    end
end
srn;
x=length(srn(:,1));
y=length(srn(1,:));
for i=1:x
    for j=1:y
        if srn(i,j)==0 && j~=y
            if srn(i,j+1)~=0
                srn(i,j)=srn(i,j+1);
                srn(i,j+1)=0;
            end
        end
        if srn(i,j)~=0
            srn(i,j)=srn(i,j)-1;
        end
    end
end
srn;
for i=1:x-1
    for j=1:y
        srno(i,j)=srn(i+1,j);
    end
end
b=length(srno);
srno;
%%%%%%%%%%%%%voltage and current calaulation%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
for i=1:nob
    Vb(i,1)=1;
end
voltage(:,1)=Vb;
for s=1:200
    
  for i=1:nob
      Lc(i,1)=conj((complex(P(i,1),Q(i,1)))/(Vb(i,1)));
  end
  Lc;
  for i=1:br
      bc(i,1)=Lc(i+1,1);
  end
  bc;
  n=length(srno(1,:));
  for i=br-1:-1:1
      for k=1:n
          if srno(i,k)~=0
              u=srno(i,k);
              bc(i,1)=bc(i,1)+bc(u,1);
          end
      end
  end
  bc;
  for i=2:nob
      
      g=0;
      for a=1:b
          if n>1
              if srno(a,2)==i-1
                  u=srno(a,1);%%%%%%%bus 2,3,6
                  Vb(i,1)=((Vb(u,1))-((bc(i-1,1))*(complex((R(i-1,1)),X(i-1,1))))); %%%%%bus 19,23,26
                  g=1;
              end
              if n>2
              if srno(a,3)==i-1
                 u=srno(a,1); 
                  Vb(i,1)=((Vb(u,1))-((bc(i-1,1))*(complex((R(i-1,1)),X(i-1,1)))));
                   g=1;
              end
              end
          end
      end
      if g==0    
      Vb(i,1)=((Vb(i-1,1))-((bc(i-1,1))*(complex((R(i-1,1)),X(i-1,1)))));
      end
  end
  s=s+1;
  voltage(:,s)=Vb;

  if abs(abs(voltage(:,s))-abs(voltage(:,s-1)))<0.00001 %%%%%%%tolerance%%%%%%%%%%%
  break
  end
end
Lc;
bc;
Vb;
  for i=1:br
      S_total(i+1,1)=Vb(i+1,1)*conj(bc(i,1));
      S_total(1,1)=S_total(2,1);
  end
vbp=[abs(Vb)   angle(Vb)*180/pi];

for i=1:nob
     va(i,2:3)=vbp(i,1:2);
end
for i=1:nob
    va(i,1)=i;
end
va;
bcp=[abs(bc)   angle(bc)*180/pi];
PL(1,1)=0;
QL(1,1)=0;
%% %%%%%%%%%%%losses%%%%%%%%%%%%%%%
for f=1:br
    Pl(f,1)=(bcp(f,1)^2)*R(f,1);
    Ql(f,1)=(bcp(f,1)^2)*X(f,1);
    PL(1,1)=PL(1,1)+Pl(f,1);
    QL(1,1)=QL(1,1)+Ql(f,1);
end
Plosseskw=(Pl)*(1000*MVAb);
Qlosseskw=(Ql)*(1000*MVAb);
PL=(PL)*(1000*MVAb);
BaseCase_PL=PL;
QL=(QL)*(1000*MVAb);
BaseCase_QL=QL;
% voltage=vbp(:,1);
% angle=vbp(:,2)*(pi/180);
end



                 
    
    

            
        
    
    
    
    