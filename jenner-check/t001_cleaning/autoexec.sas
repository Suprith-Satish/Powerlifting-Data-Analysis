options obs=100; /* cap input rows for the captured run */
libname powmeet ".";
/* stand-in rows with the column shape cleaning.sas reads */
data powmeet.meet;
  input meetID MeetPath :$12. MeetTown :$10. MeetState :$4. MeetName :$20.;
  datalines;
1 usapl/01 Dallas TX Nationals
1 usapl/01 Dallas TX Nationals
2 ipf/02 Oslo NO Worlds
3 wpc/03 Perth WA Open
;
run;
data powmeet.powerlift;
  input meetID Name :$12. Sex :$1. squat4kg bench4kg deadlift4kg wilks best3squatkg best3benchkg best3deadliftkg;
  datalines;
1 Alex M . . . 300.1 200 140 240
1 Alex M . . . 300.1 200 140 240
2 Bea F . . . 280.5 150 90 200
3 Chen M . . . 410.2 260 180 300
;
run;
