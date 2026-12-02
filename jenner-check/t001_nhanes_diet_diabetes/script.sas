/* Import steps: the proc http / xport downloads are replaced by the stand-in tables from autoexec.sas; the data preparation, formats and descriptive tests below are the original. */

data GHB; set GHB.GHB_I;
if LBXGH ne .;
keep SEQN LBXGH;
run;
data DBQ; set DBQ.DBQ_I;
if DBQ700 not in (.,7,9);
keep SEQN DBQ700;
run;
data DEMO; set DEMO.DEMO_I;
if 21 le RIDAGEYR le 65;
if DMDEDUC2 not in (.,7,9);
keep SEQN RIDAGEYR DMDEDUC2 RIAGENDR;
run;
data PAQ; set PAQ.PAQ_I;
if PAQ665 not in (.,7,9);
keep SEQN PAQ665;
run;

* Sorting our data files and merging them in the file "FINAL";

proc sort data = GHB;
by SEQN;
run;
proc sort data = DBQ;
by SEQN;
run;
proc sort data = DEMO;
by SEQN;
run;
proc sort data = PAQ;
by SEQN;
run;

data FINAL;
merge demo (in = a)
	PAQ (in = b)
	GHB (in = c)
	DBQ (in = d);
by SEQN;
if a and b and c and d;
run;
proc format;
value dbtsf 1 = 'Diabetes' 0 = 'No Diabetes';
value dietf 1 = 'Poor' 0 = 'Not Poor';
value eduf 1 = 'College or above' 0 = 'High school graduate';
value paqf 1 = 'Yes' 2 = 'No';
value sex 1 = 'Male' 2 = 'Female';
run;

data FINAL; set FINAL;
if LBXGH >= 6.5 then dbts_status = 1;
else if LBXGH < 6.5 then dbts_status = 0;
if DBQ700 in (4,5) then diet = 1;
else if DBQ700 in (1,2,3) then diet = 0;
if DMDEDUC2 in (1,2,3) then edu = 0;
else if DMDEDUC2 in (4,5) then edu = 1;
format dbts_status dbtsf. diet dietf. edu eduf. PAQ665 paqf. RIAGENDR sex.;
run;
proc sort data = FINAL;
by diet;
run;

proc freq data = FINAL;
table diet;
run;
proc means mean std data = FINAL; 
var RIDAGEYR;
by diet;
run;
proc ttest data = FINAL;
var  ridageyr;
class diet;
run;
proc freq data = FINAL;
table dbts_status edu PAQ665 RIAGENDR;
by diet;
run;
proc freq data = final;
table dbts_status*diet edu*diet PAQ665*diet RIAGENDR*diet /chisq;
run;
