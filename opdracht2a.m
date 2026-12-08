volgorde = 'roygbv' - 'a' + 1;
indices = 1:6;
positie = 1;
verschuiving = [0 0 0 0 0 1; 1 0 0 0 0 0; 0 1 0 0 0 0; 0 0 1 0 0 0; 0 0 0 1 0 0; 0 0 0 0 1 0];

gegevens = 'ryogbv' - 'a' + 1;
totaal = 0;
nieuw = 0;
for c = gegevens
    nieuw = disp(indices(volgorde==c));
    totaal = totaal + mod(nieuw-positie-1, 5);
end