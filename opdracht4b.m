rij = char(replace(join(readlines('data4full.txt'),""), "?", " ")) - ' '; % maakt er een asciitabel van, ? vervangen door spatie (zelfde effect)

totaal = 0;


minstep = 1;
for step = 1:size(rij, 2)
    passed = true;
    disp(step)
    for ci = 1:size(rij, 2)
        sample = rij(ci:step:size(rij, 2));
        uniek = unique(sample, "sorted");
        if size(uniek, 2)>1
            if uniek(1)~=0 || size(uniek, 2)>2
                passed = false;
            end
        end
    end
    if passed
        minstep = step;
        break;
    end
end
totaal = totaal + minstep;
disp(totaal)