/* cap input rows for the captured run */
options obs=100;

/* sample inputs standing in for the author's private data library */
libname data '.';
data data.class_birthdate;
  input Name $ Gender $ Age Height Weight Birthdate : date9.;
  datalines;
Alice F 13 56.5 84.0 12JAN2007
Barbara F 13 65.3 98.0 03MAR2007
Carol F 14 62.8 102.5 21JUL2006
Henry M 14 63.5 102.5 15SEP2006
James M 12 57.3 83.0 30NOV2008
Jane F 12 59.8 84.5 08FEB2008
Janet F 15 62.5 112.5 19APR2005
Jeffrey M 13 62.5 84.0 02JUN2007
John M 12 59.0 99.5 11OCT2008
Joyce F 11 51.3 50.5 25DEC2009
Judy F 14 64.3 90.0 14MAY2006
Louise F 12 56.3 77.0 07AUG2008
Mary F 15 66.5 112.0 29JAN2005
Philip M 16 72.0 150.0 17MAR2004
Robert M 12 64.8 128.0 05JUL2008
Ronald M 15 67.0 133.0 23NOV2005
Thomas M 11 57.5 85.0 09APR2009
William M 15 66.5 112.0 31AUG2005
;
run;
data data.class_teachers;
  input Name $ Teacher : $10.;
  datalines;
Alice Thomas
Barbara Thomas
Carol Maria
Henry Maria
James Thomas
Jane Maria
Janet Thomas
Jeffrey Maria
John Thomas
Joyce Maria
Judy Thomas
Louise Maria
Mary Thomas
Philip Maria
Robert Thomas
Ronald Maria
Thomas Maria
William Thomas
;
run;
data data.class_quiz;
  input Name $ quiz1-quiz5;
  datalines;
Alice 7 8 9 6 7
Barbara 8 9 10 7 8
Carol 5 6 7 8 6
Henry 6 7 . 5 7
James 9 10 8 9 10
Jane 7 7 8 8 9
Janet 4 5 6 5 .
Jeffrey 8 6 7 7 8
John 10 9 9 8 9
Joyce 6 7 7 8 8
Judy 9 9 10 10 9
Louise 5 4 6 7 7
Mary 8 8 9 9 10
Philip 7 . 8 6 7
Robert 6 6 7 7 8
Ronald 9 8 8 9 9
Thomas 4 5 5 6 6
William 7 8 7 8 9
;
run;
