A = sortrows(readmatrix("data6full.txt"),1);
% blok om de 2026 te vervangen door 1681 want de maker probeert je te laten
% trippen
teVervangen = (A==2026);
A(teVervangen) = 1681;

fullRange = 1:1681;
fullRange = fullRange';
connecties = zeros(1681, 4);
consGevonden = ones(1681, 1); % zegt van alles de positie die ingevuld kan worden

% tabel maken met in elke rij de connecties van id i en de 4 erna
for i = 1:size(A, 1)
    for col = 1:4
        n = A(i, col+1);
        m = A(i, 1);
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

hoekjes = fullRange(consGevonden==3); % 4 hoeken
afstanden = ones(1681, 4)*100; % afstand tot elk hoekje, eerst op 50

for i = 1:4
    afstanden(hoekjes(i), i) = 1;
end

n = 1;
while n<25 % na 25 loops zijn alle afstanden berekend blijkbaar
    n = n+1;
    for i = 1:1681
        buren = connecties(i, :);
        buren = buren(buren>0);
        buurAfstanden = afstanden(buren', :)+1;
        buurAfstanden = [buurAfstanden; afstanden(i, :)];
        afstanden(i, :) = min(buurAfstanden, [], 1);
    end
end

% varianties = (afstanden-41).^2;
% varianties = sum(varianties, 2);
% disp(sortrows([fullRange varianties afstanden], 2))