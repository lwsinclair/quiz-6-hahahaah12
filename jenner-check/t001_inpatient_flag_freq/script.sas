*** EPI5143 Quiz 6 - Question A (Han, Arum) ;
*** patients with at least 1 inpatient encounter that started in 2003 ;

data quiz6;
  set nencounter;
run;

proc contents data=quiz6;
run;

*only encounters that started in 2003;
data quiz_2003;
  set quiz6;
  if year(datepart(EncStartDtm)) = 2003;
run;

proc freq data=quiz_2003;
  table EncVisitTypeCd;
run;

proc sort data=quiz_2003;
  by EncPatWID;
run;

*flatfile to end up 1 row per patient id - inpatient flagging and count;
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

ods listing;

*frequency table to find the answer;
proc freq data=quiz_2003_flat_inpt;
  tables inpt inptcount;
run;
