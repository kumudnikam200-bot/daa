function res=compare(nut, bolt)
    if nut < bolt then
        res = -1;
    elseif nut > bolt then
        res = 1;
    else
        res = 0;
    end
endfunction

function [partitionedNuts, pivotIndex]=partitionNuts(nuts, pivotBolt)
    less = [];
    greater = [];
    pivotNut = [];

    for i = 1:length(nuts)
        cmp = compare(nuts(i), pivotBolt);
        if cmp == -1 then
            less = [less, nuts(i)];
        elseif cmp == 1 then
            greater = [greater, nuts(i)];
        else
            pivotNut = nuts(i);
        end
    end

    partitionedNuts = [less, pivotNut, greater];
    pivotIndex = length(less) + 1;
endfunction

function [partitionedBolts, pivotIndex]=partitionBolts(bolts, pivotNut)
    less = [];
    greater = [];
    pivotBolt = [];

    for i = 1:length(bolts)
        cmp = compare(pivotNut, bolts(i));
        if cmp == -1 then
            greater = [greater, bolts(i)];
        elseif cmp == 1 then
            less = [less, bolts(i)];
        else
            pivotBolt = bolts(i);
        end
    end

    partitionedBolts = [less, pivotBolt, greater];
    pivotIndex = length(less) + 1;
endfunction

function [sortedNuts, sortedBolts]=matchNutsAndBolts(nuts, bolts)
    if length(nuts) <= 1 then
        sortedNuts = nuts;
        sortedBolts = bolts;
        return;
    end

    pivotBolt = bolts(1);

    [partitionedNuts, pivotIndex] = partitionNuts(nuts, pivotBolt);
    pivotNut = partitionedNuts(pivotIndex);

    [partitionedBolts, _] = partitionBolts(bolts, pivotNut);

    [leftNuts, leftBolts] = matchNutsAndBolts(partitionedNuts(1:pivotIndex-1), partitionedBolts(1:pivotIndex-1));
    [rightNuts, rightBolts] = matchNutsAndBolts(partitionedNuts(pivotIndex+1:$), partitionedBolts(pivotIndex+1:$));

    sortedNuts = [leftNuts, pivotNut, rightNuts];
    sortedBolts = [leftBolts, pivotBolt, rightBolts];
endfunction

clc;
n = 5;

nuts = [1, 4, 2, 5, 3];
bolts = [1, 5, 4, 3, 2];

disp("Original nuts: ");
disp(nuts);

disp("Original bolts: ");
disp(bolts);

[sortedNuts, sortedBolts] = matchNutsAndBolts(nuts, bolts);

disp("Matched nuts: ");
disp(sortedNuts);

disp("Matched bolts: ");
disp(sortedBolts);
