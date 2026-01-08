// Load IPCV toolbox for image processing functions
atomsLoad("IPCV");

// Clear console, variables, and close any open figures
clc;
clear;
close;

// Read the input image (can be color or grayscale)
img = imread("image.jpeg");

// Convert the image to grayscale if it is a color image
if size(img, 3) == 3 then
    gray = rgb2gray(img);
else
    gray = img;
end

// Convert image to 8-bit format so pixel values stay between 0 and 255
gray = uint8(gray);

// Create the negative of the grayscale image
// Each pixel value is inverted
negative = 255 - gray;

// Choose a threshold value
T = 120;

// Convert the image into a binary image using thresholding
// Pixels above threshold become white, others become black
threshold_img = uint8(gray > T) * 255;

// Open a new figure window
figure;

// Show the grayscale image
subplot(1,3,1);
imshow(gray);
title("Grayscale Image");

// Show the negative image
subplot(1,3,2);
imshow(negative);
title("Negative Image");

// Show the thresholded image
subplot(1,3,3);
imshow(threshold_img);
title("Thresholded Image");

