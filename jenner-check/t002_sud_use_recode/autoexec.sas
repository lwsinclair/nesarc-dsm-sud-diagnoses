options obs=100;

/* Mock DSM-IV per-substance abuse/dependence flags (0/1), standing in for
 * the suddsm dataset produced by create_dsm_diag.sas. Columns match the
 * variable names sud_prevalence.sas reads. 10 rows. */
data suddsm;
  input x_alcdep4 x_alcab4
        x_seddep4 x_sedabuse4 x_opdep4 x_opabuse4
        x_madep4  x_maabuse4  x_cocdep4 x_cocabuse4;
  datalines;
1 0 0 0 0 0 0 0 0 0
0 1 0 0 0 0 0 0 0 0
0 0 1 0 0 1 0 0 0 0
1 1 0 0 1 0 0 0 0 0
0 0 0 0 0 0 1 1 0 0
0 0 0 1 0 0 0 0 1 0
1 0 1 1 1 1 1 1 1 1
0 0 0 0 0 0 0 0 0 1
0 0 0 0 0 0 0 0 0 0
1 1 1 1 0 0 0 0 0 0
;
run;
