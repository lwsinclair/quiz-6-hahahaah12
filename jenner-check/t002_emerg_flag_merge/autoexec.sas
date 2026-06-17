options obs=100 formchar="|----|+|---+=|-/\<>*";

/* ------------------------------------------------------------------
   Mock of the class data table clasdat.nencounter referenced by the
   original quiz script. Real data lives on a course server disk
   (libname clasdat "C:\SAS\epi5143 classdata"); here we build a
   small, shape-compatible sample in WORK so the original analysis
   runs end to end.

   Columns mirror those the script reads:
     EncPatWID      patient id (numeric)
     EncVisitTypeCd visit type (INPT / EMERG / AMBU ...)
     EncStartDtm    encounter start as a SAS datetime
   ------------------------------------------------------------------ */
data nencounter;
  length EncVisitTypeCd $5;
  input EncPatWID EncVisitTypeCd $ year month day;
  EncStartDtm = dhms(mdy(month, day, year), 8, 0, 0);
  format EncStartDtm datetime20.;
  drop year month day;
datalines;
101 INPT  2003 1 15
101 EMERG 2003 2 20
101 AMBU  2003 3 10
102 EMERG 2003 4 1
102 EMERG 2003 5 9
103 INPT  2003 6 30
104 AMBU  2003 7 4
104 AMBU  2003 8 12
105 EMERG 2003 9 18
105 INPT  2003 10 22
106 AMBU  2003 11 5
107 EMERG 2003 12 25
108 INPT  2002 6 1
108 EMERG 2003 1 2
109 EMERG 2004 3 3
110 INPT  2003 2 14
110 INPT  2003 3 15
110 EMERG 2003 4 16
111 AMBU  2003 5 5
112 EMERG 2003 7 7
;
run;
