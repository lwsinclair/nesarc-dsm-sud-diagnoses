/* Adapted from create_dsm_diag.sas (MHDS-NYSPI-CU/nesarc-dsm-sud-diagnoses).
 * Two macros work together to turn recoded criteria into a diagnosis:
 *   %sumMiss counts met criteria but preserves missingness when every present
 *            value is 0 yet some are missing (can't rule a disorder out);
 *   %diag    applies a DSM cut-point to the criteria count to set the 0/1
 *            diagnosis, leaving it missing when the count itself is missing.
 * Both macro bodies are verbatim from the upstream file; they run against the
 * mock crit dataset in autoexec.sas with a cut-point of 2 criteria. */

%macro sumMiss (sumvar, varlist);
	if nmiss(of &varlist) > 0 and sum(of &varlist)=0 then &sumvar=.;
	else &sumvar=sum(of &varlist);
%mend;

%macro diag (finalvar, sumvar, cutpt);
	if &sumvar >= &cutpt then &finalvar=1;
	else if . < &sumvar < &cutpt then &finalvar=0;
%mend;

data diag;
  set crit;
  %sumMiss(x_masum, masym1 masym2 masym3 masym4 masym5);
  %diag(x_madx, x_masum, 2);
run;

proc print data=diag; run;
