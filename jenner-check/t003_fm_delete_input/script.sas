data fm;
input Gender $@;
if Gender='M' then delete;
input age 2. height 2.;
datalines;
M 2368
F 4462
;
run;
proc print data=fm;
run;
