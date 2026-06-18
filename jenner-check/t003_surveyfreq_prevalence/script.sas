/* Adapted from sud_prevalence.sas (MHDS-NYSPI-CU/nesarc-dsm-sud-diagnoses).
 * The upstream prevalence estimates are weighted complex-survey proportions:
 * VARSTRAT defines strata, VARUNIT the PSUs, AUDWEIGHT the analysis weight.
 * This is the "current DSM-IV dependence prevalence" PROC SURVEYFREq call,
 * verbatim except for a trimmed TABLES list, run on the mock suddsm1 in
 * autoexec.sas. */

proc surveyfreq data=suddsm1;
  tables x_anydep4 x_alcdep4 x_anydep_noalc4 / col row;
  strata VARSTRAT;
  cluster VARUNIT;
  weight AUDWEIGHT;
run;
