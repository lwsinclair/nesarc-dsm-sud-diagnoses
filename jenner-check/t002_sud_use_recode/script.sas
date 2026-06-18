/* Adapted from sud_prevalence.sas (MHDS-NYSPI-CU/nesarc-dsm-sud-diagnoses).
 * Recreates the "any use disorder" roll-up logic: a substance "use disorder"
 * (DSM-IV) is dependence OR abuse, taken via max(of ...); the any-substance
 * flags fold the per-substance use disorders together. Assignment statements
 * are taken verbatim from the upstream DATA suddsm1 step, run against the mock
 * suddsm in autoexec.sas. */

data suddsm1;
  set suddsm;
  x_alcuse4 = max(of x_alcdep4, x_alcab4);
  x_seduse4 = max(of x_seddep4, x_sedabuse4);
  x_opuse4  = max(of x_opdep4,  x_opabuse4);
  x_mause4  = max(of x_madep4,  x_maabuse4);
  x_cocuse4 = max(of x_cocdep4, x_cocabuse4);

  x_anyuse_noalc4 = max(of x_seduse4, x_opuse4, x_mause4, x_cocuse4);
  x_anydep_noalc4 = max(of x_seddep4, x_opdep4, x_madep4, x_cocdep4);

  x_anyuse4 = max(of x_anyuse_noalc4, x_alcuse4);
  x_anydep4 = max(of x_anydep_noalc4, x_alcdep4);
run;

proc print data=suddsm1;
  var x_anyuse4 x_anydep4 x_anyuse_noalc4 x_alcuse4
      x_seduse4 x_opuse4 x_mause4 x_cocuse4;
run;
