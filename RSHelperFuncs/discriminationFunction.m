function [x] = discriminationFunction(...
  a, ...
  interval ...
)
  [~, col] = size(a);

  numGroups = floor((col - 1) / interval);
  x = zeros(1, numGroups);

  acc = 0;
  u = 1;
  j = 1;

  for i = 1:col-1
      if u ~= interval
          acc = acc + abs( a(1,i) - a(1,i+1) );
          u = u + 1;
      else
          x(j) = acc;
          acc = 0;
          j = j + 1; 
          u = 0;
      end
  end
end