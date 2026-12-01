proc export data=powmeet.meet
    outfile="./Meets.xlsx"
    dbms=xlsx;
run;

proc export data=powmeet.powerlift
    outfile="./Powerlifts.xlsx"
    dbms=xlsx;
run;