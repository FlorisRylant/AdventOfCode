A = char(readlines("data7full.txt"));
codes = strings(size(A, 1), 1);
witruimtes = zeros(size(A, 1), 6);
coordinaten = zeros(size(A, 1), 2); % handmatig checken of 0,0 geen oplossing is
coordsGevonden = zeros(size(A, 1), 1);

for i = 1:size(A, 1)
    spaties = [0 find(A(i, :)==' ', 5, 'first')];
    witruimtes(i, :) = spaties;
    codes(i) = string(A(i, spaties(1)+1:spaties(2)-1));
end
% positie shovel = 803

n = 0;
while n < 5 && ~coordsGevonden(803)
    n = n +1;
    fprintf("Iteratie %d - %d coordinaten gevonden\n", n, sum(coordsGevonden))
    for i = 1:size(coordinaten, 1)
        if coordsGevonden(i)
            continue
        end
        woorden = strings(1, 5);
        for j = 1:5
            woorden(j) = string(A(i, witruimtes(i, j)+1:witruimtes(i, j+1)-1));
        end
        switch woorden(3)
            case "at" % absolute coordinaten gegeven
                coordsGevonden(i) = 1;
                co = split(woorden(4), ',');
                coordinaten(i, 1) = str2num(co(1));
                coordinaten(i, 2) = str2num(co(2));
            case "between"
                spaties = [0 find(A(i, :)==' ', 7) size(A(i, :), 2)];
                woorden = strings(1, 6);
                for j = 1:6
                    woorden(j) = string(A(i, spaties(j)+1:spaties(j+1)-1));
                end
                i1 = codes==woorden(4);
                i2 = codes==woorden(6);
                if any(coordsGevonden(i1)) && any(coordsGevonden(i2))
                    coordsGevonden(i) = 1;
                    disp(woorden(4))
                    disp(woorden(6))
                    disp(coordinaten(i1, :))
                    disp(coordinaten(i2, :))
                    baseCoords1 = coordinaten(i1, :);
                    baseCoords2 = coordinaten(i2, :);
                    coordinaten(i, :) =  (baseCoords1 + baseCoords2)/2;
                end
            otherwise
                i2 = codes==woorden(5);
                if coordsGevonden(i2)
                    coordsGevonden(i) = 1;
                    co = split(woorden(3), ',');
                    baseCoords = coordinaten(i2, :);
                    coordinaten(i, 1) = baseCoords(1) + str2num(co(1));
                    coordinaten(i, 2) = baseCoords(2) + str2num(co(2));
                end
        end
    end
end