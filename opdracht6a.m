A = sortrows(readmatrix("data6full.txt"),1);

teVervangen = (A==2026);
A(teVervangen) = 1681;
A