/* LCTA2.sas reads glucagon5_export_Fons.csv with PROC IMPORT; this inline
   table stands in for the export's NR and glucagon columns. */
data lct;
input nr gluk0 gluk2 gluk3 gluk4 gluk5;
datalines;
1 62.6 32.6 55.6 49.7 75.2
2 69.4 86.0 97.2 55.5 54.1
3 44.7 50.1 60.1 62.8 26.9
4 42.1 96.4 44.9 36.0 29.6
5 47.9 77.9 58.0 66.8 60.2
6 52.1 79.8 63.9 27.9 72.7
7 66.0 60.5 57.7 63.6 57.0
8 53.9 121.3 61.0 77.1 38.1
9 55.8 65.7 78.5 91.6 76.9
10 60.0 78.1 53.4 101.7 58.9
11 40.0 57.9 86.3 8 57.5
12 59.9 90.6 79.1 70.4 53.9
13 44.4 29.4 92.7 52.9 43.4
14 52.3 65.4 64.1 63.6 49.5
15 68.0 64.9 79.8 74.9 66.5
16 72.2 94.2 92.8 83.5 94.1
17 88.5 101.5 82.0 105.8 88.3
18 59.7 83.4 47.3 111.5 99.7
19 50.7 57.1 89.6 51.5 72.0
20 43.7 71.8 64.5 52.8 76.1
21 58.6 23.0 79.8 43.2 69.0
22 83.3 95.6 100.8 119.2 73.2
23 52.5 71.4 87.9 71.6 56.1
24 87.5 113.6 79.0 88.1 99.5
25 41.9 62.8 46.8 46.0 36.6
26 81.2 76.9 80.7 102.2 114.8
27 43.4 54.5 74.2 66.3 31.5
28 54.0 72.6 56.0 76.2 63.5
29 62.3 80.7 74.5 54.4 87.5
30 46.6 30.1 83.5 80.7 51.4
;
run;

data lct;
set lct;
log_gluk0 = log(gluk0);
log_gluk2 = log(gluk2);
log_gluk3 = log(gluk3);
log_gluk4 = log(gluk4);
log_gluk5 = log(gluk5);
dgluk2 = gluk2 - gluk0 + 130;
dgluk3 = gluk3 - gluk0 + 130;
dgluk4 = gluk4 - gluk0 + 130;
dgluk5 = gluk5 - gluk0 + 130;
glukr = gluk5/gluk0;
run;
proc univariate data=lct normal;
var dgluk2-dgluk5 glukr;
histogram dgluk2-dgluk5 glukr;
run;
data lct;
set lct;
z=0;
run;
proc transreg data=lct maxiter=0 nozeroconstant;
model boxcox(dgluk2 dgluk3 dgluk4 dgluk5 / parameter=1)=identity (z);
run;
data lct;
set lct;
log_dgluk2 = (dgluk2**1.75 + 1)/1750;
log_dgluk3 = (dgluk3**1.75 + 1)/1750;
log_dgluk4 = (dgluk4**1.75 + 1)/1750;
log_dgluk5 = (dgluk5**1.75 + 1)/1750;
run;
proc univariate data=lct normal;
var log_dgluk2-log_dgluk5;
histogram log_dgluk2-log_dgluk5;
run;
