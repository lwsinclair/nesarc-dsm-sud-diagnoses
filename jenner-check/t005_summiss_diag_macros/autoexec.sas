options obs=100;

/* Mock recoded symptom flags (1/0/.) for one substance, as they exist after
 * the %missing recode in create_dsm_diag.sas. Feeds the %sumMiss + %diag
 * criteria-counting and diagnosis logic. 6 rows. */
data crit;
  input masym1 masym2 masym3 masym4 masym5;
  datalines;
1 0 . 1 0
0 0 0 0 0
1 1 1 1 1
. . 0 1 0
1 1 0 . 0
0 1 1 1 1
;
run;
