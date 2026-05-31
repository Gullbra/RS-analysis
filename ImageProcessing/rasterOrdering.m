% Raster ordering
%
% Traverses the image row-by-row from top-left to bottom-right.
%
% Example:
%
% → → →
% → → →
% → → →
%
% For a 3x3 image:
%
% 1 → 2 → 3
%           ↓
% 4 → 5 → 6
%           ↓
% 7 → 8 → 9
%
% =>
%
% 1 2 3
% 4 5 6
% 7 8 9
%
% Preserves horizontal adjacency but introduces a jump
% between the end of one row and the start of the next.


function output = rasterOrdering(in)
    output = reshape(in.', 1, []);
end