\p 60
default(parisizemax,1600000000);
solvefield(P,K,D)=
{
 my(nf=nfinit(P),W,T,A,B,nA,nB,nC,nD,F,g,sol,v,z,q);
 if(nf.disc!=D,error("wrong field discriminant"));
 W=nf.zk;
 T=matkerint(Mat(vector(3,i,trace(Mod(W[i],P)))));
 if(matsize(T)!=[3,2],error("bad trace-zero lattice"));
 A=nfbasistoalg(nf,T[,1]); B=nfbasistoalg(nf,T[,2]);
 nA=norm(A);nB=norm(B);nC=norm(A+B);nD=norm(A-B);
 F=nA*x^3+((nC-nD)/2-nB)*x^2+((nC+nD)/2-nA)*x+nB;
 g=content(F);
 if(poldegree(F)!=3 || !polisirreducible(F/g),error("bad norm binary form"));
 if(2%g,return(0));
 sol=thue(thueinit(F/g,1),-2/g);
 for(i=1,#sol,
   v=sol[i][1]*A+sol[i][2]*B;
   if(trace(v)!=0 || norm(v)!=-2,error("inconsistent solver output"));
   z=trace(v^2)/6;
   if(type(z)!="t_INT" || z==1,next);
   q=(z^3-1)/K;
   if(type(q)!="t_INT" || q<0 || !issquare(q),next);
   print(["Z",K,z,D]);
 );
 1
};
kernel(K)=
{
 my(k3=valuation(K,3),k2=valuation(K,2),B,D,v,res=0);
 for(i=0,1,
  for(j=0,2,
   B=3+2*(j-1)-k3;
   if(k3, B=2*j-k3);
   if(k2 && i==0,next);
   D=K*2^(2*i)*3^B;
   if(type(D)!="t_INT" || (D%4!=0 && D%4!=1),next);
   v=nflist("S3",abs(D),if(D>0,0,1));
   for(s=1,#v,res+=solvefield(v[s],K,D));
  );
 );
 print(["K",K,res]);
};
batch(lo,hi)=
{
 for(k=lo,hi,
  if(issquarefree(k),
   kernel(k);kernel(-k)
  )
 );
 print(["DONE",lo,hi]);
};
