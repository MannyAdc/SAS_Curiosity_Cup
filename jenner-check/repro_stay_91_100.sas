/* Simulated stays, 100 rows, one row per length-of-stay band (variable names as in SasCuriosityCup_StayAlert.sas). */
data train_data;
  length Stay $ 12;
  do i = 1 to 100;
    k = mod(i, 11) + 1;
    Stay = scan('0-10 11-20 21-30 31-40 41-50 51-60 61-70 71-80 81-90 91-100 More', k, ' ');
    output;
  end;
  drop i k;
run;

/* As written in the repo: the WHEN value is '91-10'. */
data as_written;
  set train_data;
  select (Stay);
    when ('0-10')   Stay_sort = 5;
    when ('11-20')  Stay_sort = 15.5;
    when ('21-30')  Stay_sort = 25.5;
    when ('31-40')  Stay_sort = 35.5;
    when ('41-50')  Stay_sort = 45.5;
    when ('51-60')  Stay_sort = 55.5;
    when ('61-70')  Stay_sort = 65.5;
    when ('71-80')  Stay_sort = 75.5;
    when ('81-90')  Stay_sort = 85.5;
    when ('91-10')  Stay_sort = 95.5;
    when ('More')   Stay_sort = 105.5;
    otherwise;
  end;
run;

/* With the WHEN value matching the band label. */
data fixed;
  set train_data;
  select (Stay);
    when ('0-10')   Stay_sort = 5;
    when ('11-20')  Stay_sort = 15.5;
    when ('21-30')  Stay_sort = 25.5;
    when ('31-40')  Stay_sort = 35.5;
    when ('41-50')  Stay_sort = 45.5;
    when ('51-60')  Stay_sort = 55.5;
    when ('61-70')  Stay_sort = 65.5;
    when ('71-80')  Stay_sort = 75.5;
    when ('81-90')  Stay_sort = 85.5;
    when ('91-100') Stay_sort = 95.5;
    when ('More')   Stay_sort = 105.5;
    otherwise;
  end;
run;

title "As written: rows with Stay_sort missing";
proc freq data=as_written;
  where missing(Stay_sort);
  tables Stay / nocum;
run;

title "With '91-100': rows with Stay_sort missing";
proc freq data=fixed;
  where missing(Stay_sort);
  tables Stay / nocum;
run;
title;
