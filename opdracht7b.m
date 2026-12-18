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

X = zeros(a, k+1);
Y = zeros(a, k+1);

for i = 1:a % i-de vergelijking
    h = hints(i, :);
    i1 = find(keys==h(1));
    if h(3) == "at"
        coords = split(h(4), ",");
        % punt rechtstreeks gedefinieerd: xi = ... en yi = ...
        X(i, i1) = 1;
        Y(i, i1) = 1;
    elseif h(4) == "from"
        i2 = find(keys==h(5));
        coords = split(h(3), ",");
        % x1 - x2 = ... en y1 - y2 = ...
        X(i, [i1 i2]) = [1 -1];
        Y(i, [i1 i2]) = [1 -1];
    else
        coords = ["0" "0"];
        i2 = find(keys==h(4));
        i3 = find(keys==h(6));
        % x1 = 1/2 (x2 + x3) => 2*x1 - x2 - x3 = 0
        X(i, [i1 i2 i3]) = [2 -1 -1];
        Y(i, [i1 i2 i3]) = [2 -1 -1];
    end
    X(i, k+1) = str2num(coords(1));
    Y(i, k+1) = str2num(coords(2));
end

oplX = rref(X);
oplY = rref(Y);