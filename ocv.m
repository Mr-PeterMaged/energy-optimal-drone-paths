function U = ocv(soc)
%OCV  Voltage of the resting 4-cell battery at a state of charge 0..1 (typical lithium polymer curve).
s = [0 0.05 0.1 0.2 0.3 0.4 0.5 0.6 0.7 0.8 0.9 1]; u = [3.27 3.61 3.69 3.73 3.77 3.79 3.82 3.87 3.92 3.98 4.06 4.2]; U = 4*interp1(s,u,min(1,max(0,soc)),'pchip');
end
