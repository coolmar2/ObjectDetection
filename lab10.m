% import image
image = imread('lab10.jpg');

% apply avg filter
avg_img = fspecial("average");
average = imfilter(image, avg_img);

% convert to gray
gray = rgb2gray(average);

% create the median filter
median = medfilt2(gray);

% create binary image
binary = imbinarize(median);

% display comparison images
figure;
subplot(1, 2, 1); imshow(image); title('Original Color Image');
subplot(1, 2, 2); imshow(average); title('Average Filtered Image');

figure;
subplot(1, 2, 1); imshow(average); title('Average Filtered Image');
subplot(1, 2, 2); imshow(gray); title('Gray Image');

figure;
subplot(1, 2, 1); imshow(gray); title('Gray Image');
subplot(1, 2, 2); imshow(median); title('Median Filtered Gray Image');

figure;
subplot(1, 2, 1); imshow(median); title('Median Filtered Gray Image');
subplot(1, 2, 2); imshow(binary); title('Binarized Image');

% Calculate values
cc = bwconncomp(binary);
stats = regionprops(cc, 'Centroid', 'Area', 'Perimeter');
centroid = stats.Centroid;
area = stats.Area;
perimeter = stats.Perimeter;
aspectratio = area / (perimeter^2);

% Display table
resulttable = table(centroid, area, perimeter, aspecratio, ...
    'VariableNames', {'Centroid', 'Area', 'Perimeter', 'AspectRatio'});
disp(resulttable);