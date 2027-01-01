function W = wind_at(p,wind,z)
%WIND_AT  Wind at height z (1 x n) when it blows with [x y] = wind at 20 m: weaker near the ground.
W = [wind(1);wind(2);0]*(max(1,z)/p.windref).^p.windexp;
end
