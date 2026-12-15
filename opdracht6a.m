A = sortrows(readmatrix("data6full.txt"),1);
% blok om de 2026 te vervangen door 1681 want de maker probeert je te laten
% trippen
teVervangen = (A==2026);
A(teVervangen) = 1681;

fullRange = 1:1681;
fullRange = fullRange';
connecties = zeros(1681, 4);
consGevonden = ones(1681, 1); % zegt van alles de positie die ingevuld kan worden

for i = 1:size(A, 1)
    for col = 1:4
        n = A(i, col+1);
        m = A(i, 1);
        fprintf("positie %d en %d zijn verbonden\n", m, n)
        if n>0
            if ~any(connecties(m, :)==n)
                connecties(m, consGevonden(m)) = n;
                consGevonden(m) = consGevonden(m) + 1;
            end
            if ~any(connecties(n, :)==m)
                connecties(n, consGevonden(n)) = m;
                consGevonden(n) = consGevonden(n) + 1;
            end            
        end
    end
end
disp([fullRange connecties])