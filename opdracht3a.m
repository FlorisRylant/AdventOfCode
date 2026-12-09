A = readmatrix("data3full.csv");

totaal = 0;
for rij = 1:size(A, 1)-1
    for kolom = 1:size(A, 2)-1
        for k = 1:min(size(A)-[rij kolom]) % kiest een vierkant met zijde k
            for i = 1:k
                totaal = totaal + min([A(rij, kolom+i) A(rij+k-i, kolom) A(rij+k, kolom+k-i) A(rij+i, kolom+k)]);
            end
        end
    end
end
disp(totaal)