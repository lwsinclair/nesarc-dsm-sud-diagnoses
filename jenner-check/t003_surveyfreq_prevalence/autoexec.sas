options obs=100;

/* Mock NESARC-style complex-survey dataset: stratum (VARSTRAT), PSU
 * (VARUNIT), survey weight (AUDWEIGHT) and three DSM-IV dependence flags.
 * Stands in for suddsm1 in sud_prevalence.sas. 20 rows across 4 strata. */
data suddsm1;
  input VARSTRAT VARUNIT AUDWEIGHT x_anydep4 x_alcdep4 x_anydep_noalc4;
  datalines;
1 1 1421.3 1 1 0
1 1  987.6 0 0 0
1 2 1203.8 1 0 1
1 2  765.2 0 0 0
2 1 1556.9 1 1 1
2 1  834.7 0 0 0
2 2 1098.4 0 0 0
2 2 1322.1 1 1 0
3 1  912.5 0 0 0
3 1 1187.0 1 0 1
3 2 1043.6 0 0 0
3 2 1399.8 1 1 1
4 1  876.3 0 0 0
4 1 1265.4 1 1 0
4 2 1078.9 0 0 0
4 2  954.1 1 0 1
1 1 1188.2 0 0 0
2 2 1011.7 1 1 0
3 1 1290.6 0 0 0
4 2 1133.5 1 0 1
;
run;
