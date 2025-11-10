function a = mergeSort(a)
    if length(a) > 1 then
        m = floor(length(a) / 2);
        l = a(1:m);
        r = a(m+1:$);
        l = mergeSort(l);
        r = mergeSort(r);

        a = [];
        while ~isempty(l) & ~isempty(r) do
            if l(1) < r(1) then
                a($+1) = l(1);
                l(1) = [];
            else
                a($+1) = r(1);
                r(1) = [];
            end
        end
        a = [a(:)' l(:)' r(:)'];
    end
endfunction

x = [5 3 1 4 2];
x = mergeSort(x);
disp(x);
