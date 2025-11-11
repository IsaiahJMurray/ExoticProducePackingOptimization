function P = patterns3(n)
% P is (3n) x K where K = (3n)!/(n!)^3
m = 3*n;
K = factorial(m)/(factorial(n)^3);
P = zeros(m, K, 'uint8');

col = 1;
idx1 = nchoosek(1:m, n);           % choose positions for label 1
for i = 1:size(idx1,1)
    rest = setdiff(1:m, idx1(i,:));    % remaining positions
    idx2 = nchoosek(rest, n);          % choose positions for label 2
    for j = 1:size(idx2,1)
        v = uint8(3*ones(m,1));        % default label 3
        v(idx1(i,:)) = 1;
        v(idx2(j,:)) = 2;
        P(:,col) = v;
        col = col + 1;
    end
end
end
