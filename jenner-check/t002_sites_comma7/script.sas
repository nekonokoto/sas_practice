data sites;
input age site:$20. hits comma7.;
datalines;
12 http://sad.com  123,456
132 http://happy.com  56,723
;
run;
proc print data=sites;
run;
