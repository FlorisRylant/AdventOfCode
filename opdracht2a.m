volgorde = 'roygbv' - 'a' + 1;
indices = 1:6;
positie = 1;
verschuiving = [0 0 0 0 0 1; 1 0 0 0 0 0; 0 1 0 0 0 0; 0 0 1 0 0 0; 0 0 0 1 0 0; 0 0 0 0 1 0];

gegevens = 'roygbv' - 'a' + 1;
gegevens = gegevens' == volgorde; % maakt een array met de positie van de gegevenstekens

totaal = 0;
stappen = [1 0 0 0 0 0; gegevens];

for i = 1:size(gegevens, 1)
    verschil = stappen(i+1, :) - stappen(i, :);
    verschil = verschil * [1:6]';
    verschil = mod(verschil-1, 6) + 1;
    totaal = totaal + verschil;
end
disp(totaal)