A = readmatrix("data3full.csv");

totaal = 0;
for rij = 1:size(A, 1)-1
    for kolom = 1:size(A, 2)-1
        if A(rij, kolom)==1
            for r = rij+1:size(A,1)
                for k = kolom+1:size(A,2)
                    if r - rij == k - kolom
                        totaal = totaal + min([A(rij, k), A(r, kolom), A(r, k)]);
                    end
                end
            end

        end
    end
end
disp(totaal)