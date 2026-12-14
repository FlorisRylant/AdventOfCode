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

tester = 1:10;
tester = tester';
for i = 0:9
    bewerken(tester, i)
end