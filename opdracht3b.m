A = readmatrix("data3.csv");
bomen = zeros(sum(A, "all"), 2);
at = 1;
for rij = 1:size(A, 1)
    for kolom = 1:size(A, 2)
        if A(rij, kolom)
            bomen(at, 1) = rij;
            bomen(at, 2) = kolom;
            at = at+1;
        end
    end
end

verschillen_rij = bomen(:, 1)'-bomen(:,1)
verschillen_kol = bomen(:, 2)'-bomen(:,2)