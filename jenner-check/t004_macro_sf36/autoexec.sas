/* cap input rows for the captured run */
options obs=100;

/* Mock SF-36 questionnaire responses at baseline (timepoint suffix "bl"),
   one row per participant, standing in for the derived trial data so the
   %SF36 scoring macro can run in isolation. Item value ranges follow the
   SF-36 instrument (items 3a-3j are 1-3, item 7 is 1-6, the rest 1-5). */
data sf36_baseline;
  input participantid SF36_1_bl SF36_2_bl SF36_3a_bl SF36_3b_bl SF36_3c_bl SF36_3d_bl SF36_3e_bl SF36_3f_bl SF36_3g_bl SF36_3h_bl SF36_3i_bl SF36_3j_bl SF36_4a_bl SF36_4b_bl SF36_4c_bl SF36_4d_bl SF36_5a_bl SF36_5b_bl SF36_5c_bl SF36_6_bl SF36_7_bl SF36_8_bl SF36_9a_bl SF36_9b_bl SF36_9c_bl SF36_9d_bl SF36_9e_bl SF36_9f_bl SF36_9g_bl SF36_9h_bl SF36_9i_bl SF36_10_bl SF36_11a_bl SF36_11b_bl SF36_11c_bl SF36_11d_bl;
  datalines;
1  1  1  3  2  1  1  1  3  1  3  3  3  1  5  4  1  1  1  2  2  5  5  1  5  2  5  4  2  4  5  3  1  2  4  3  3
2  2  2  2  1  1  2  1  2  2  3  2  1  4  5  1  4  1  5  3  5  3  5  2  1  1  2  3  1  2  1  4  3  4  3  2  3
3  3  2  3  2  3  3  3  1  3  3  1  3  2  2  4  4  3  5  2  3  1  2  1  3  4  3  1  2  5  3  2  4  4  4  2  3
4  2  2  3  3  3  2  3  3  2  3  2  2  2  2  5  4  1  1  1  2  6  2  4  5  1  4  4  5  4  5  3  5  1  1  5  3
5  3  1  2  2  1  2  1  3  3  2  3  1  5  1  3  5  5  2  2  3  2  5  5  1  5  3  4  1  1  3  3  2  1  2  5  1
6  1  4  1  3  1  1  3  2  3  1  2  3  5  4  2  5  2  3  4  3  4  5  4  1  2  2  1  3  1  5  5  2  5  2  1  1
7  1  2  1  1  2  1  3  1  2  3  2  1  5  2  5  5  4  2  4  4  2  1  1  4  3  4  4  4  1  1  1  4  3  1  2  2
8  2  5  2  1  2  1  2  2  1  1  2  3  1  1  5  1  1  2  2  4  4  4  2  4  1  2  4  1  4  3  4  3  4  5  4  2
9  2  3  1  1  3  3  3  1  3  2  1  1  5  4  5  5  2  1  5  1  2  1  5  1  2  4  1  5  2  5  5  1  5  1  4  5
10  5  5  2  2  1  3  3  2  1  2  2  1  3  4  3  1  1  4  5  5  1  1  5  2  5  3  2  3  1  2  3  3  2  4  5  3
11  5  5  1  3  3  2  3  1  1  2  1  1  5  2  3  3  5  2  3  2  6  3  5  4  3  1  1  4  3  1  1  3  2  3  2  4
12  5  4  3  1  1  1  3  1  3  1  2  3  5  2  4  2  1  3  3  1  3  2  2  1  3  5  4  5  2  2  2  2  4  1  2  3
;
run;
