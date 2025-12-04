clear all; clc; close all;
%Display an image from a file.
% imtool('board.tif')
%Display an indexed image.
% [X,map] = imread('trees.tif')
% [X,map] = imread('Picture.tif')
%imtool(X,map)Display a grayscale image.
% I = imread('cameraman.tif');
% I = imread('Picture.tif');
% I = imread('Picture.png');
z=zeros(2500,1);
y=z; 
f=z;
I = imread('CTHYAG_ABS_new.png');
% imtool(I)
% imtool('Picture.tif','DisplayRange',[0 1])
% Display a grayscale image, adjusting the display range. 
h = imtool(I,[0 80]);


% A = getimage(h)

[x, y, A, flag] = getimage(h);
% close(h)
% x
% y
% flag
min=90;
max=330;

min_x=1;
max_x=450;

real_density=3.25;
max1=119;

for i=min_x:max_x
%     if i>1200; max1=51; end;
    for j=min:max
        if A(j,i,3)<=max1
%             if A(j,i,2)<=49;
            z(i+348)=(max-j)*real_density/(max-min);
%             end;
        end
    end
end
sum=0;

% for i=1:2500
%     y(i)=z(i)*i;
%     sum=sum+y(i); 
%     if i<890; sum1000=sum; end;
% end;
sum
% for i=1:2500
%     y(i)=y(i)/sum;          % *5/6.185;
%    sum1000
% 
% end;
% sum1=0;
% for i=1:2500
%     
%     sum1=sum1+y(i);
%     f(i)=sum1;
% end;
% sum1

% 
% i=1:2500;
% plot(i,f(i));
hold on
i=350:800;
plot(i,z(i));

i=1:2500;
% plot(i,1*y(i),'color','g');
% A=zeros(2500,1);
% dlmwrite('sunspec2500.txt', f , 'delimiter', '\n');
dlmwrite('CTHYAG_ABS_new.txt', z , 'delimiter', '\n');

%  A=dlmread('sunspec10.txt')
%  i=225:2500;
% plot(i,A(i));


% i=1:1000;
% plot(i,A(i));


% [x, y, A, flag] = getimage(h)
% %     [...] = getimage
% 
% imshow rice.png
% I = getimage;
% 
% imtool cameraman.tif
% I = getimage(imgca);