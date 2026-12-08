/* cap input rows for the captured run */
options obs=100;

/* stand-in for the 0/1 item-response file read from the author's local path:
   30 respondents x 100 items, with item difficulty varying from item to item */
data test1_raw;
  array V(100) V1-V100;
  do r = 1 to 30;
    do j = 1 to 100;
      V(j) = (mod(r * 7 + j * 13, 100) < (j * 0.97 + 1));
    end;
    output;
  end;
  drop r j;
run;
