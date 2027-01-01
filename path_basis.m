function B = path_basis(knots,t)
%PATH_BASIS  Matrices of a degree-5 B-spline: B{1}*c = position, B{2}*c = speed, B{3}*c = acceleration at times t (c: control points).
k = knots(:)'; t = t(:); n = numel(k)-6; M = cell(1,6); N = double(t>=k(1:end-1)&t<k(2:end)); N(t>=k(end),find(diff(k)>0,1,'last')) = 1; M{1} = N; for d = 1:5, Q = zeros(numel(t),size(N,2)-1); for i = 1:size(Q,2), a = k(i+d)-k(i); b = k(i+d+1)-k(i+1); if a>0, Q(:,i) = (t-k(i))/a.*N(:,i); end, if b>0, Q(:,i) = Q(:,i)+(k(i+d+1)-t)/b.*N(:,i+1); end, end, N = Q; M{d+1} = N; end
B{1} = N; D = eye(n); for j = 1:2, d = 6-j; m = size(D,1); E = zeros(m-1,m); for i = 1:m-1, g = k(i+6)-k(i+j); if g>0, E(i,i) = -d/g; E(i,i+1) = d/g; end, end, D = E*D; B{j+1} = M{6-j}(:,j+1:end-j)*D; end
end
