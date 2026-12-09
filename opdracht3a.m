A = readmatrix("data3.csv");

totaal = 0;
for rij = 1:size(A, 1)-1
    for kolom = 1:size(A, 2)-1
        if A(rij, kolom)==1
            for r = rij:size(A,1)
                for k = 1:size(A,2)
                    if min(rij == r, kolom == k)
                        rijVerschil = r - rij;
                        kolomVerschil = k - kolom;
                        if kolom + (r - rij) <= size(A, 2) & rij

                            totaal = totaal + min([A(r, k), A(r, kolom), A(r, k)]);
                        end
                    end
                end
            end

        end
    end
end
disp(totaal)