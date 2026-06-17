*** EPI5143 Quiz 6 - emergency flagging + dataset linking (Han, Arum) ;
*** builds inpatient and emergency flat files (1 row/patient) then ;
*** merges them, keeping only patients present in the inpatient file ;

data quiz6;
  set nencounter;
run;

data quiz_2003;
  set quiz6;
  if year(datepart(EncStartDtm)) = 2003;
run;

proc sort data=quiz_2003;
  by EncPatWID;
run;

*1 row per patient - inpatient flag/count;
data quiz_2003_flat_inpt;
  set quiz_2003;
  by EncPatWID;
  if first.EncPatWID then do;
    inpt = 0; inptcount = 0;
  end;
  if EncVisitTypeCd = 'INPT' then do;
    inpt = 1; inptcount = inptcount + 1;
  end;
  if last.EncPatWID then output;
  retain inpt inptcount;
run;

*1 row per patient - emergency flag/count;
data q2003_emerg_flat;
  set quiz_2003;
  by EncPatWID;
  if first.EncPatWID then do;
    emerg = 0; emergcount = 0;
  end;
  if EncVisitTypeCd = 'EMERG' then do;
    emerg = 1; emergcount = emergcount + 1;
  end;
  if last.EncPatWID then output;
  retain emerg emergcount;
run;

proc freq data=q2003_emerg_flat;
  tables emerg emergcount;
run;

*link inpt and emerg, keep rows from the inpatient file (in=a);
data link;
  merge quiz_2003_flat_inpt (in=a) q2003_emerg_flat (in=b);
  by EncPatWID;
  if a;
run;

proc print data=link;
  var EncPatWID inpt inptcount emerg emergcount;
run;
