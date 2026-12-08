/* Simulated rows with the repo's variable names: 100 patients, insurance coded 1-4. */
data intern;
  call streaminit(2024);
  do i = 1 to 100;
    insurance = 1 + mod(i, 4);
    p = 0.25 + 0.12 * (insurance - 1) * (mod(insurance, 2) = 1) + 0.05 * (insurance = 2);
    bone_modifying_therapy = (rand('uniform') < p);
    output;
  end;
  drop i p;
run;

title 'As written: third ESTIMATE repeats 1 0 0';
proc logistic data = intern descending;
  class insurance (ref = "1") / param = ref;
  model bone_modifying_therapy = insurance;
  estimate "medicare vs medicaid" insurance 1 0 0 / exp;
  estimate "medicare vs private"  insurance 0 1 0 / exp;
  estimate "medicare vs other"    insurance 1 0 0 / exp;
run;

title 'Fixed: third ESTIMATE is 0 0 1';
proc logistic data = intern descending;
  class insurance (ref = "1") / param = ref;
  model bone_modifying_therapy = insurance;
  estimate "medicare vs medicaid" insurance 1 0 0 / exp;
  estimate "medicare vs private"  insurance 0 1 0 / exp;
  estimate "medicare vs other"    insurance 0 0 1 / exp;
run;
