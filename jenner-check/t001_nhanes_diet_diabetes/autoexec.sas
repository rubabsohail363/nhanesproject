options obs=100; /* cap input rows for the captured run */

/* Stand-in for the NHANES 2015-16 files the script downloads: 90 deterministic
   rows per file, including the missing / 7 / 9 codes the script filters out. */
libname GHB "."; libname DBQ "."; libname DEMO "."; libname PAQ ".";
data GHB.GHB_I;
  do SEQN=1 to 90;
    LBXGH = 4.8 + mod(SEQN*13,20)/10;
    if mod(SEQN,17)=0 then LBXGH=.;
    output;
  end;
run;
data DBQ.DBQ_I;
  do SEQN=1 to 90;
    DBQ700 = 1 + mod(SEQN*3 + floor(SEQN/5),5);
    if mod(SEQN,19)=0 then DBQ700=7;
    if mod(SEQN,23)=0 then DBQ700=.;
    output;
  end;
run;
data DEMO.DEMO_I;
  do SEQN=1 to 90;
    RIDAGEYR = 15 + mod(SEQN*7,60);
    DMDEDUC2 = 1 + mod(SEQN*5,5);
    if mod(SEQN,29)=0 then DMDEDUC2=9;
    RIAGENDR = 1 + mod(floor(SEQN/3),2);
    output;
  end;
run;
data PAQ.PAQ_I;
  do SEQN=1 to 90;
    PAQ665 = 1 + mod(floor(SEQN/2)+SEQN,2);
    if mod(SEQN,31)=0 then PAQ665=9;
    output;
  end;
run;
