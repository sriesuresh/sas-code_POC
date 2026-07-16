/* cap input rows for the captured run */
options obs=100;

/* Jenner's built-in sashelp library does not ship sashelp.fish (only 12 reference
   tables are available). Substitute a small mock table with the same Species
   column the script groups by, covering the same 7 species as real sashelp.fish,
   so the PROC SQL / PROC SORT / DATA step logic in the script runs unmodified. */
data fish_mock;
   length Species $10 Weight 8 Length1 8;
   input Species $ Weight Length1;
   datalines;
Bream 242.0 23.2
Bream 290.0 24.0
Parkki 55.0 13.5
Parkki 60.0 14.3
Perch 5.9 7.5
Perch 32.0 12.5
Pike 200.0 30.0
Pike 300.0 32.0
Roach 40.0 12.9
Roach 69.0 16.5
Smelt 6.7 9.3
Smelt 7.5 10.0
Whitefish 270.0 23.6
Whitefish 290.0 24.0
;
run;
