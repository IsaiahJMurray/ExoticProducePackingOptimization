function W = makeW_gaussian(Nside, r, sigma)
N = Nside*Nside;
[JJ,II] = meshgrid(1:Nside,1:Nside);
xy = [II(:), JJ(:)];
D = pdist2(xy,xy,'euclidean');

A = exp(-(D./sigma).^2); 
A(D==0) = 0;             
A(D>r)  = 0;             % truncate beyond radius
A = sparse(A);

rowSum = sum(A,2);
W = spdiags(1./max(rowSum,1),0,N,N)*A;
end
