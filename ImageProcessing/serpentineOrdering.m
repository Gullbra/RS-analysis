% Serpentine (snake) ordering
%
% Traverses alternate rows in opposite directions.
%
% Example:
%
% → → →
% ← ← ←
% → → →
%
% For a 3x3 image:
%
% 1 → 2 → 3
%         ↓
% 6 ← 5 ← 4
% ↓
% 7 → 8 → 9
%
% =>
%
% 1 2 3
% 6 5 4
% 7 8 9
%
% Preserves horizontal adjacency and avoids large jumps
% between consecutive rows.

function output = serpentineOrdering(in)

    [rows, cols] = size(in);

    output = zeros(1, rows*cols);
    idx = 1;

    for r = 1:rows
        if mod(r,2)==1
            rowData = in(r,:);
        else
            rowData = in(r,end:-1:1);
        end

        output(idx:idx+cols-1) = rowData;
        idx = idx + cols;
    end
end