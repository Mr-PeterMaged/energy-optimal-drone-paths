function vi = inflow(T,up,side,p)
%INFLOW  Speed of the air drawn through a propeller (Glauert's momentum theory). T: thrust, up: climbing speed along the axis, side: speed across it.
vh2 = max(T,0)/(2*p.rho*p.A); up = max(up,-0.5*sqrt(vh2)); vi = sqrt(vh2); for k = 1:8, s = sqrt(side.^2+(up+vi).^2)+1e-9; g = vi-vh2./s; dg = 1+vh2.*(up+vi)./s.^3; vi = max(0,vi-g./max(0.3,dg)); end
end
