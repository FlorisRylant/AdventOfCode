clear;
clc;
% we werken met kolommatrices
function [out] = toevoegen(in, new)
    out = 10*in + new;
end

function [out] = substitueren(in, A, B)
    out = [];
    for i = 1:size(in, 1)
        out(i, 1) = str2num(replace(int2str(in(i)), A, B));
    end
end

function [out] = backspace(in)
    out = floor(in/10);
end

function [out] = maal(in, A)
    out = in .* A;
end

function [out] = delen(in, A)
    out = floor(in ./ A);
end

function [out] = octal(in)
    out = str2num(dec2base(in, 8));
end

uitkomsten=[];

function [out] = bewerken(in, i)
    switch i
        case 1
            out = toevoegen(in, 4);
        case 2
            out = maal(in, 9);
        case 3
            out = toevoegen(in, 6);
        case 4
            out = delen(in, 2);
        case 5
            out = substitueren(in, '1', '9');
        case 6
            out = maal(in, 7);
        case 7
            out = substitueren(in, '0', '9');
        case 8
            out = octal(in);
        case 9
            out = backspace(in);
        otherwise
            out = in;
    end
end

maxN = 10000;
allnums = 0:maxN-1;
allnums = allnums';
oldAccessible = zeros(maxN, 1); % geeft steeds weer of getal 1 eronder maakbaar is
newAccessible = oldAccessible;
newAccessible(1) = 1;
n = 1;
ronde = 1;
while ~all(newAccessible==oldAccessible) || ronde<3 % blijven gaan zolang er iets verandert
    disp(ronde)
    if all(newAccessible==oldAccessible)
        ronde = ronde + 1;
    else
        ronde = 1;
    end
    for i = 1:9
        oldAccessible = newAccessible; % even oldAccessible overschrijven
        accessed = allnums(oldAccessible==1); % alle cijfers die je als input kunt gebruiken
        results = unique(bewerken(accessed, i)); % de unieke resultaten van die inputs met bewerking i
        results = results(results<maxN); % checkt dat ze op het scherm passen
        newAccessible = zeros(maxN, 1); % newAccessible voorbereiden
        newAccessible(results+1) = 1; % alle getallen die bereikt zijn in newAccessible steken
        newAccessible = max(newAccessible, oldAccessible); % combineren
    end
    n = n + 1;
end
bereikt = allnums(newAccessible==1);
disp(bereikt)
sum(bereikt)
sum(newAccessible)
