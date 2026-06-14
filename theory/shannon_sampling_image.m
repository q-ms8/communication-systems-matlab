% Clear workspace and close all figures
clear; clc; close all;

% Step 1: Load and convert the image to grayscale
img = imread('compressed_image.jpg');  % Use built-in grayscale image
img = double(img) / 255;        % Normalize to [0, 1]

% Step 2: Define sampling rate (downsampling factor)
samplingFactor = 4;  % Try changing this (e.g., 2, 4, 8) to see effects

% Step 3: Downsample the image (simulate low sampling rate)
sampled_img = img(1:samplingFactor:end, 1:samplingFactor:end);

% Step 4: Reconstruct the image (using interpolation)
[m, n] = size(img);
[x, y] = meshgrid(1:n, 1:m);
[xs, ys] = meshgrid(1:samplingFactor:n, 1:samplingFactor:m);

% Zero-order hold interpolation (nearest-neighbor)
reconstructed_img = interp2(xs, ys, sampled_img, x, y, 'nearest');

% Step 5: Display results
figure;
subplot(1, 3, 1); imshow(img); title('Original Image');
subplot(1, 3, 2); imshow(sampled_img); title('Sampled Image');
subplot(1, 3, 3); imshow(reconstructed_img); title('Reconstructed Image');

% Optional: Calculate MSE between original and reconstructed image
mse = mean((img(:) - reconstructed_img(:)).^2);
disp(['Mean Squared Error (MSE): ', num2str(mse)]);
