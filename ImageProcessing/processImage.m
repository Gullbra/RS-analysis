function [pixelMatrix] = processImage(pathToImage)

    arguments (Input)
        pathToImage string
    end

    % Convert to matrix of pixel values
    pixelMatrix = imread(pathToImage);

    % Extract first(hardcoded) channel
    pixelMatrix = pixelMatrix(:,:,1);

    % cast matrix as double
    pixelMatrix = double(pixelMatrix);

    % Order pixel values according to an algorithm:
    % * Raster - This aligns with the underlying Fridrich et al. (2002) paper (doi: 10.1117/12.465263). 
    %     Preserves spatial neighborhoods and keeps the model theoreticaly justified
    % * Zigzag - used by the original repo. 
    %     Looks at vertical and horizontal relationships between pixels as well as diagonal, 
    %     which might acctually make the discriminary function less orientation-dependent, but the ordering 
    %     does not preserve spatial neighborhoods, which makes the quadratic estimate p = x / (x -0.5) less 
    %     theoretically justified, since it relies on assumptions on how regular and singular groups 
    %     change under flipping.
    % * Serpentine - Might be a very slight improvment of Raster
    %     It avoids the long jumps between rows ex (0, 1000) -> (1, 1000) instead of (0, 1000) -> (1, 0)
    pixelMatrix = rasterOrdering(pixelMatrix);
    % pixelMatrix = zigzagOrdering(pixelMatrix);
    % pixelMatrix = serpentineOrdering(pixelMatrix);
end