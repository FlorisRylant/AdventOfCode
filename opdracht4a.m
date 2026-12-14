A = char(replace(readlines('data4full.txt'), "?", "")) - ' '; % maakt er een asciitabel van, ? vervangen door spatie (zelfde effect)

% for lengte = 8:-1:1
%     mogelijk = zeros(size(A, 1), lengte-1);
%     for i = 1:lengte-1
%         onderdeel = A(:, i:lengte:8);
%         onderdeel = sort(onderdeel,2);
%         grootsteNul = onderdeel(:, size(onderdeel,2)) == 0;
%         find(onderdeel)
%     end
% end

for ri = 1:size(A, 1)
    rij = A(ri, :);
    minstep = 1;
    for step = 1:8
        passed = true;
        for ci = 1:8
            sample = rij(ci:step:8);
            uniek = unique(sample, "sorted");
            if size(uniek, 2)>1
                if uniek(1)~=0 || size(uniek, 2)>2
                    disp(sample)
                    passed = false;
                end
            end
        end
        if passed
            minstep = step;
        end
    end
end