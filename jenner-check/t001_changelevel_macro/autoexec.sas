options obs=100;

/* Mock severity-scored input for the %changelevel macro.
 * Stands in for the post-processing dataset suddsm in sud_prevalence.sas;
 * each *ud5sev variable is a DSM-5 criteria count (0..11). 8 rows. */
data suddsm;
  input x_pyaud5sev x_sedud5sev x_opud5sev x_anyud5sev;
  datalines;
0 0 0 0
1 0 0 1
2 1 0 2
4 0 3 4
1 1 1 1
6 2 0 6
0 0 2 2
3 0 0 3
;
run;
