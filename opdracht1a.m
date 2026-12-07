type data1full.txt;

fID = fopen("data1full.txt", "r");

A = fscanf(fID, '%f');
fclose(fID);
B = unique(A)';
disp(B)
aantallen = sum(A==B);
highest = sortrows([B' aantallen'], 2,"descend");
disp(highest)
disp(prod(highest(1:3, 1)))