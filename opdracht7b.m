clc;
A = char(unique(readlines("data7full.txt")));
a = size(A, 1);
keys = "";
coords = zeros(1000, 3); % derde coordinaat is nul of een, afhankelijk van of het gevonden is
usedHint = zeros(a, 1); % onthoudt of de hint gebruikt is
hints = strings(a, 6);

% alle ID's uit de hints halen
for i = 1:a
    zin = string(A(i, :));
    woorden = split(zin, " ");
    hints(i, :) = woorden(1:6);
    for w = woorden'
        if contains("at and between from is", w)
            continue
        elseif contains(w, ",")
            continue
        end
        if ~any(keys==w)
            keys = [w; keys];
        end
    end
end
keys = sort(keys(1:size(keys, 1)-1));
k = size(keys, 1);

X = zeros(k, k+1);
Y = zeros(k, k+1);

for h = hints'
    disp(h')
    key1 = h(1);
    i1 = find(keys==key1);
    if h(3) == "at"
        coords = split(h(4), ",");
        X(i1, k+1) = str2num(coords(1));
        Y(i1, k+1) = str2num(coords(2));
    end
end