/* LCTA.sas reads glucagon_cross_lagged_LCT.xlsx with PROC IMPORT; this
   inline table stands in for the workbook's "out2grps" sheet. */
data lct2grps;
input tuefnr bmi matsuda_isi grp1prb grp2prb group
      time01-time05 bz01-bz05 ins01-ins05 ffami01-ffami05
      gluk01 gluk02 gluk05;
datalines;
1 20.6 7.21 0.65 0.35 1 0 30 60 90 120 4.7 6.2 6.0 5.6 5.1 45.7 144.0 135.6 178.0 197.4 0.431 0.224 0.268 0.078 0.16 51.6 44.7 72.6
2 21.9 11.11 0.37 0.63 1 0 30 60 90 120 5.0 6.2 6.7 5.9 5.4 44.9 276.7 139.5 169.6 139.8 0.55 0.307 0.143 0.211 0.073 56.7 46.1 41.6
3 22.8 10.58 0.88 0.12 1 0 30 60 90 120 4.9 7.2 7.0 6.3 5.5 42.5 264.7 280.0 208.7 107.0 0.354 0.292 0.095 0.137 0.079 44.7 70.7 49.9
4 23.4 6.64 0.45 0.55 1 0 30 60 90 120 5.0 7.8 6.3 6.2 5.7 29.4 168.9 137.5 155.5 148.5 0.305 0.126 0.167 0.124 0.125 78.1 60.6 67.0
5 23.5 12.24 0.87 0.13 1 0 30 60 90 120 5.2 6.3 6.1 5.4 5.2 26.3 115.4 122.1 95.0 117.8 0.21 0.344 0.203 0.093 0.089 53.9 44.9 79.7
6 21.4 6.69 0.1 0.9 1 0 30 60 90 120 4.9 6.7 6.8 5.7 5.3 38.2 341.2 255.6 188.9 103.8 0.347 0.167 0.231 0.148 0.15 53.2 72.5 74.1
7 23.1 11.92 0.23 0.77 1 0 30 60 90 120 5.0 5.9 6.1 6.5 5.6 49.7 335.8 162.1 113.8 99.1 0.279 0.176 0.204 0.2 0.158 59.2 72.0 66.4
8 22.9 12.0 0.48 0.52 1 0 30 60 90 120 4.7 7.3 6.8 6.3 5.5 28.2 150.3 263.4 206.3 88.1 0.531 0.37 0.21 0.121 0.123 45.2 78.8 61.1
9 21.2 12.97 0.83 0.17 1 0 30 60 90 120 4.8 6.4 6.4 5.6 5.8 36.5 250.0 263.3 145.4 193.3 0.401 0.258 0.186 0.074 0.111 47.3 72.0 58.9
10 21.8 8.61 0.52 0.48 1 0 30 60 90 120 5.0 6.8 6.1 6.2 5.7 47.8 217.7 208.6 158.8 138.0 0.477 0.238 0.188 0.14 0.17 68.0 77.7 62.4
13 27.7 6.69 0.63 0.37 2 0 30 60 90 120 5.6 7.0 7.2 6.3 6.1 28.2 338.3 175.7 110.6 108.5 0.22 0.175 0.148 0.115 0.148 71.6 61.0 50.7
14 27.1 5.67 0.55 0.45 2 0 30 60 90 120 5.2 7.1 7.2 6.7 5.8 42.2 531.0 211.6 319.9 244.9 0.454 0.226 0.154 0.079 0.074 72.5 56.8 77.0
15 34.8 5.35 0.28 0.72 2 0 30 60 90 120 5.2 6.8 6.7 7.1 5.8 49.1 246.3 216.3 79.3 163.6 0.39 0.251 0.127 0.144 0.059 54.2 57.6 53.1
16 29.1 4.93 0.53 0.47 2 0 30 60 90 120 5.6 8.2 6.7 6.5 6.1 26.1 468.8 400.4 260.5 251.6 0.525 0.16 0.186 0.143 0.157 105.2 99.1 95.0
17 29.1 2.16 0.13 0.87 2 0 30 60 90 120 5.3 7.8 7.3 6.5 5.6 43.7 328.2 277.7 269.8 84.7 0.495 0.188 0.104 0.109 0.145 77.8 98.8 74.5
18 33.2 5.83 0.62 0.38 2 0 30 60 90 120 5.5 6.7 6.9 6.1 5.5 41.8 408.2 326.0 163.1 197.3 0.386 0.242 0.112 0.199 0.082 116.6 59.1 111.5
19 31.0 3.34 0.21 0.79 2 0 30 60 90 120 5.8 6.9 7.6 6.4 6.1 42.6 213.3 402.3 219.7 74.4 0.201 0.248 0.173 0.115 0.075 66.4 73.7 103.6
20 28.1 6.63 0.71 0.29 2 0 30 60 90 120 5.7 7.1 7.5 6.2 5.5 27.5 468.5 191.9 349.8 130.5 0.306 0.253 0.125 0.125 0.171 107.8 101.8 99.6
21 33.5 2.25 0.73 0.27 2 0 30 60 90 120 5.4 7.2 7.2 6.1 5.7 43.5 528.4 183.2 268.8 143.4 0.423 0.224 0.121 0.095 0.083 96.1 85.1 97.9
22 28.3 2.96 0.09 0.91 2 0 30 60 90 120 5.3 6.8 7.6 6.5 5.8 34.4 258.5 115.1 159.3 310.1 0.25 0.251 0.205 0.195 0.084 60.8 73.8 112.1
;
run;

/*wide to long format*/
data lct2grps;
set lct2grps;
gluk03=.;
gluk04=.;
run;
proc sort data=lct2grps;
by tuefnr;
run;
data lctg;
set lct2grps;
keep tuefnr bmi matsuda_isi grp1prb grp2prb group;
run;
proc transpose data=lct2grps out= longt prefix=time;
by tuefnr;
var time01-time05;
run;
proc transpose data=lct2grps out= longb prefix=bz;
by tuefnr;
var bz01-bz05;
run;
proc transpose data=lct2grps out= longi prefix=ins;
by tuefnr;
var ins01-ins05;
run;
proc transpose data=lct2grps out= longf prefix=ffami;
by tuefnr;
var FFAMI01-FFAMI05;
run;
proc transpose data=lct2grps out= longg prefix=gluk;
by tuefnr;
var gluk01-gluk05;
run;
data lct_long;
merge longt /*(rename=(time1=time) drop=_name_)*/ longb longi longf longg lctg;
by tuefnr;
run;

/*boxcox*/
data lct_long;
set lct_long;
z=0;
run;
proc transreg data=lct_long maxiter=0 nozeroconstant;
model boxcox(gluk1 ins1 bz1 / parameter=1)=identity (z);
run;
proc transreg data=lct_long maxiter=0 nozeroconstant;
where time1=0;
model boxcox(bmi matsuda_isi / parameter=1)=identity (z);
run;
data lct_long;
set lct_long;
log_gluk = log(gluk1);
log_ins = (ins1**0.25 + 1)/0.25;
log_bz = (bz1**-.5 +1)/-0.5;
log_bmi = (bmi**-0.75 + 1) / -0.75;
log_matsuda = log(matsuda_isi);
run;
/*mixed model between 2groups*/
proc mixed data = lct_long;
class tuefnr time1 group;
model log_gluk = time1|group / residual solution cl;
repeated time1 / sub= tuefnr type=un r;
run;
proc mixed data = lct_long;
class tuefnr time1 group;
model log_ins = time1|group / residual solution cl;
repeated time1 / sub= tuefnr type=un r;
run;
proc mixed data = lct_long;
class tuefnr time1 group;
model log_bz = time1|group / residual solution cl;
repeated time1 / sub= tuefnr type=un r;
run;

proc mixed data= lct_long;
class tuefnr group;
where time1 = 0;
model log_BMI=group / residual solution cl;
run;
proc mixed data= lct_long;
class tuefnr group;
where time1 = 0;
model log_matsuda=group / residual solution cl;
run;
/*glm model between 2groups*/
proc glm data = lct_long;
class tuefnr time1 group;
model log_gluk = time1|group /effectsize ;
repeated time1 ;
run;
proc glm data = lct_long;
class tuefnr time1 group;
model log_ins = time1|group / effectsize;
repeated time1 ;
run;
proc glm data = lct_long;
class tuefnr time1 group;
model log_bz = time1|group / effectsize;
repeated time1 ;
run;


proc sort data=lct_long;
by group;
run;
proc means data=lct_long;
where time1=0;
class group time1;
by group;
var BMI matsuda_isi gluk1;
run;
proc corr data=lct_long;
where time1=0;
by group;
var BMI matsuda_isi gluk1;
run;
