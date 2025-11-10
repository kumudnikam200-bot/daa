function gen(n, s)
if length(s) == n then
disp(s)
return
end
gen(n, s + "0")
gen(n, s + "1")
endfunction
n = 3;
gen(n, "")
