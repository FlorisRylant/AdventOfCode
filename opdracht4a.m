A = char(replace(readlines('data4full.txt'), "?", " ")) - ' '; % maakt er een asciitabel van, ? vervangen door spatie (zelfde effect)

totaal = 0;
for ri = 1:size(A, 1)
    rij = A(ri, :);
    minstep = 1;
    for step = 8:-1:1
        passed = true;
        for ci = 1:8
            sample = rij(ci:step:8);
            uniek = unique(sample, "sorted");
            if size(uniek, 2)>1
                if uniek(1)~=0 || size(uniek, 2)>2
                    passed = false;
                end
            end
        end
        if passed
            minstep = step;
        end
    end
    totaal = totaal + minstep;
end
disp(totaal)