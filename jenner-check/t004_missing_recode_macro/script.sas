/* Adapted from create_dsm_diag.sas (MHDS-NYSPI-CU/nesarc-dsm-sud-diagnoses).
 * The %missing macro is the workhorse recode for the whole diagnosis program:
 * it declares an array over a variable list and maps the survey's 2->0, 9->.,
 * 1->1 coding across every element in one pass. Macro body is verbatim from
 * the upstream file; it runs here against the mock raw responses in
 * autoexec.sas. */

%macro missing (arrayx=, varlist=);
	array &arrayx (*) &varlist;
	do i=1 to dim(&arrayx);
		if &arrayx(i)=2 then &arrayx(i)=0;
		else if &arrayx(i)=9 then &arrayx(i)=.;
		else if &arrayx(i)=1 then &arrayx(i)=1;
	end;
	drop i;
%mend;

data recoded;
  set raw;
  %missing(arrayx=masyms, varlist=x_masym1-x_masym5);
run;

proc print data=recoded; run;
