options obs=100;

/* Mock raw NESARC criteria responses using the survey's coding convention:
 * 1 = yes, 2 = no, 9 = unknown/refused. The %missing macro normalizes these
 * to 1/0/. . Column names mirror the cannabis symptom vars in
 * create_dsm_diag.sas. 6 rows. */
data raw;
  input x_masym1 x_masym2 x_masym3 x_masym4 x_masym5;
  datalines;
1 2 9 1 2
2 2 2 2 2
1 1 1 1 1
9 9 2 1 9
2 1 2 9 1
1 2 1 2 9
;
run;
