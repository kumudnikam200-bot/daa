funcprot(0);

function flag = isin(v, x)
    flag = sum(v == x) > 0;
endfunction

function [mc, mp] = tsp(d, s, v, c, p)
    n = size(d, 1);
    mc = %inf;
    mp = [];

    if length(v) == n then
        c = c + d(s, 1);
        mc = c;
        mp = [p 1];
        return
    end

    for i = 1:n
        if ~isin(v, i) then
            [cur_mc, cur_mp] = tsp(d, i, [v i], c + d(s, i), [p i]);
            if cur_mc < mc then
                mc = cur_mc;
                mp = cur_mp;
            end
        end
    end
endfunction

d = [0 10 15 20;
     10 0 35 25;
     15 35 0 30;
     20 25 30 0];

[mc, mp] = tsp(d, 1, [1], 0, [1]);
disp("Min cost = " + string(mc))
disp("Path = " + string(mp))
