options obs=100; /* cap input rows for the captured run */
libname powmeet ".";
/* stand-in rows with the cleaned column shape export.sas writes out */
data powmeet.meet;
  input meetID MeetName :$20.;
  datalines;
1 Nationals
2 Worlds
3 Open
;
run;
data powmeet.powerlift;
  input meetID Name :$12. Sex :$1. best3squatkg best3benchkg best3deadliftkg;
  datalines;
1 Alex M 300.1 200 240
2 Bea F 280.5 150 200
3 Chen M 410.2 260 300
;
run;
