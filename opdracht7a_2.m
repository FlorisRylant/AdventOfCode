clc;
A = char(unique(readlines("data7full.txt")));
a = size(A, 1);
keys = strings(1000, 1);
coords = zeros(1000, 3); % derde coordinaat is nul of een, afhankelijk van of het gevonden is
usedHint = zeros(a, 1); % onthoudt of de hint gebruikt is

n = 0;
while ~all(usedHint) && n<500000
    teTesten = find(usedHint==0);
    j = mod(n, size(teTesten, 1))+1;
    i = teTesten(j);
    % disp(size(teTesten, 1))
    % disp(i)
    %fprintf("Loop %d (hint %d): ", n, i)
    %disp(A(i, :))

    % checken of die hint al gebruikt is
    if usedHint(i)
       %disp("  -> al gebruikt!")
       n = n + 1;
       continue
    end
    
    spaties = [0 find(A(i, :)==' ') size(A(i, :), 2)];
    key1 = A(i, 1:spaties(2)-1);
    if contains(A(i, :), "at")
        if any(keys==key1)
        %    fprintf("%s al bepaald, skip!\n", key1)
            n = n + 1;
            continue
        end
        coordLocation = find(keys=="",1);
        newCoords = A(i, spaties(4)+1:spaties(5)-1);
        newCoords = split(string(newCoords), ",");
        coords(coordLocation, :) = [str2num(newCoords(1)) str2num(newCoords(2)) 1];
        keys(coordLocation) = key1;
        usedHint(i) = 1;
        %fprintf(" -> absolute verwijzing naar %s (%d)\n", key1, coordLocation)
    elseif contains(A(i, :), "from")
        key2 = A(i, spaties(5)+1:spaties(6)-1);
        if ~xor(any(keys==key1), any(keys==key2))
            %fprintf("%s en %s zijn geven geen nuttige info\n", key1, key2)
            n = n + 1;
            continue
        end
        offset = A(i, spaties(3)+1:spaties(4)-1);
        offset = split(string(offset), ",");
        coordLocation = find(keys=="",1);        
        if any(keys==key1) % als de eerste er al inzit wordt de tweede bepaald
            keys(coordLocation) = key2;
            baseCoords = coords(find(keys==key1, 1), :);
            coords(coordLocation, :) = baseCoords - [str2num(offset(1)) str2num(offset(2)) 0];
        else
            keys(coordLocation) = key1;
            baseCoords = coords(find(keys==key2, 1), :);
            coords(coordLocation, :) = baseCoords + [str2num(offset(1)) str2num(offset(2)) 0];
        end
        usedHint(i) = 1;
        %fprintf("%s en %s bepalen elkaar\n", key1, key2)
    elseif contains(A(i, :), "between")
        key2 = A(i, spaties(4)+1:spaties(5)-1);
        key3 = A(i, spaties(6)+1:spaties(7)-1);
        coordLocation = find(keys=="",1);        
        if ~any(keys==key1) && (any(keys==key2) && any(keys==key3)) % 1e onbepaald
            keys(coordLocation) = key1;
            coords(coordLocation, :) = ( coords(find(keys==key2, 1), :) + coords(find(keys==key3, 1), :) ) /2;
            disp(key1)
            usedHint(i) = 1;
        elseif any(keys==key1) && any(keys==key2) && ~any(keys==key3) % 3e onbepaald
            keys(coordLocation) = key3;
            coords(coordLocation, :) = 2 * coords(find(keys==key1, 1), :) - coords(find(keys==key2, 1), :); % funky wiskunde
            disp(key3)
            usedHint(i) = 1;
        elseif any(keys==key1) && ~any(keys==key2) && any(keys==key3) % 2e onbepaald
            keys(coordLocation) = key2;
            coords(coordLocation, :) = 2 * coords(find(keys==key1, 1), :) - coords(find(keys==key3, 1), :);
            disp(key2)
            usedHint(i) = 1;
        end
    end
    n = n+1;
end