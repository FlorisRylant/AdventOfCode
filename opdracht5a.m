clear;
clc;
function [out] = toevoegen(in, new)
    out = 10*in + new;
end

function [out] = substitueren(in, A, B)
    out = str2num(replace(int2str(in), A, B));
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

for a = 0:9
    for b = 0:9
        for c = 0:9
            nieuw = 0;
            for bew = [a b c]
                switch bew
                    case 1
                        nieuw = toevoegen(nieuw, 4);
                    case 2
                        nieuw = maal(nieuw, 9);
                    case 3
                        nieuw = toevoegen(nieuw, 6);
                    case 4
                        nieuw = delen(nieuw, 2);
                    case 5
                        nieuw = substitueren(nieuw, '1', '9');
                    case 6
                        nieuw = maal(nieuw, 7);
                    case 7
                        nieuw = substitueren(nieuw, '0', '9');
                    case 8
                        nieuw = octal(nieuw);
                    case 9
                        nieuw = backspace(nieuw);
                end
            end
            uitkomsten(100*a+10*b+c+1) = nieuw;
        end
    end
end
disp(sum(unique(uitkomsten)))