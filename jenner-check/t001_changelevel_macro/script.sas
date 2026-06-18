/* Adapted from sud_prevalence.sas (MHDS-NYSPI-CU/nesarc-dsm-sud-diagnoses).
 * The %changelevel macro derives the two DSM-5 severity thresholds from a
 * criteria-count variable: var2 = "2+ criteria" (>=1 here), var3 = "4+ /
 * higher severity" (>1). Macro body is verbatim from the upstream file; the
 * surrounding DATA step exercises it against the mock suddsm in autoexec.sas. */

%macro changelevel (var1, var2, var3);
  if &var1 = 0 then &var2 =0;
 else &var2 =1;
  if &var1 <=1 then &var3 =0;
 else &var3 =1;
%mend;

data suddsm1;
  set suddsm;
  %changelevel(x_pyaud5sev, x_pyaud5sev1, x_pyaud5sev2);
  %changelevel(x_sedud5sev, x_sedud5sev1, x_sedud5sev2);
  %changelevel(x_opud5sev,  x_opud5sev1,  x_opud5sev2);
  %changelevel(x_anyud5sev, x_anyud5sev1, x_anyud5sev2);
run;

proc print data=suddsm1;
  var x_anyud5sev x_anyud5sev1 x_anyud5sev2
      x_pyaud5sev x_pyaud5sev1 x_pyaud5sev2;
run;
