data _null_;
infile datalines;
input Age Sex Income Color$;
number=_N_;
if sex=2 then do;
g1='Female';
g2='her';
end;
if sex=1 then do;
g1='Male';
g2='his';
end;
g3=propcase(g2);
file print;
title;
put @5 'Observation ' number 'is ' g1+(-1) '.'
/@5 g3 'age is ' age 'and ' g2 'income is ' income dollar8. '.';
put _page_;
datalines;
19 1 14000 Y
45 2 65000 G
72 2 35000 B
31 1 44000 Y
58 2 83000 W
;
run;
