% Author: Joel A. Belvis
% Project Find Darth Tater Objective 6:Color Mass
% Housekeeping
clear
close all
clc

%Darth Tater Threshholding
info = menu("Which potato would you like?", "DarthTater","Mr.Potato","Mrs.Potato");
if info == 1
subplot(2,2,1)
DarthTater = imread("PotatoHead_DarthTater.jpg");
image(DarthTater)
title("Darth Tater")
xlabel("Rows")
ylabel("Columns")
text(100,100,"Gimme ur donuts")

RedLayer1 = DarthTater(:,:,1);
GreenLayer1 = DarthTater(:,:,2);
BlueLayer1 = DarthTater(:,:,3);

%Red Darth
Red1 = (RedLayer1>210) & (GreenLayer1<110) & (BlueLayer1<110);
RedDarth = uint8(Red1)*255;
subplot(2,2,2)
image(RedDarth)
title("Red Thresh")
xlabel("Rows")
ylabel("Cols")
colormap("gray")

%Red Mass
massRed1 = sum(RedDarth(:));
[r1, c1] = find(RedDarth);
rCOM = sum(r1(:)/size(r1,1));
cCOM = sum(c1(:)/size(c1,1));
hold on 
plot(cCOM, rCOM, "r")
myStrRedDarth = sprintf("Mass = %d",massRed1);
text(300,600,myStrRedDarth,"Color","r")
hold off

%Blue Darth
Blue1 = (RedLayer1>70) & (GreenLayer1>90) & (BlueLayer1>255);
BlueDarth = uint8(Blue1)*255;
subplot(2,2,3)
image(BlueDarth)
title("Blue Thresh")
xlabel("Rows")
ylabel("Cols")
colormap("gray")

%Blue Mass
massBlue1 = sum(BlueDarth(:));
[r2, c2] = find(BlueDarth);
rCOM2 = sum(r2(:)/size(r2,1));
cCOM2 = sum(c2(:)/size(c2,1));
hold on 
plot(cCOM2, rCOM2, "r")
myStrBlueDarth1 = sprintf("Mass = %d",massBlue1);
text(300,600,myStrBlueDarth1,"Color","b")
hold off


%Black Darth
Black1 = (RedLayer1<140)& (GreenLayer1>0)&(BlueLayer1>0);
BlackDarth = uint8(Black1)*255;
subplot(2,2,4)
image(BlackDarth)
xlabel("Rows")
ylabel("Cols")
colormap("gray")

%Black Mass
massBlack1 = sum(BlackDarth(:));
[r3, c3] = find(BlackDarth);
rCOM3 = sum(r3(:)/size(r3,1));
cCOM3 = sum(c3(:)/size(c3,1));
hold on 
plot(cCOM3, rCOM3, "r")
myStrBlackDarth = sprintf("Mass = %d",massBlack1);
text(200,150,myStrBlackDarth,"Color","w")
hold off
    return;

%Mr Tater
elseif info == 2
figure(2)
subplot(2,2,1)
MrTater = imread("PotatoHead_Mr.jpg");
image(MrTater)
title("Mr.Tater")
xlabel("Rows")
ylabel("Columns")
text(100,100,"Don't take my donuts :(")

RedLayer2 = MrTater(:,:,1);
GreenLayer2 = MrTater(:,:,2);
BlueLayer2 = MrTater(:,:,3);

%Red Thresh
Red2 = (RedLayer2>210) & (GreenLayer2<110) & (BlueLayer2<110);
RedTater = uint8(Red2)*255;
subplot(2,2,2)
image(RedTater)
title("Red Thresh")
xlabel("Rows")
ylabel("Cols")
colormap("gray")

%Red Mass
massRed2 = sum(RedTater(:));
[r4, c4] = find(RedTater);
rCOM4 = sum(r4(:)/size(r4,1));
cCOM4 = sum(c4(:)/size(c4,1));
hold on 
plot(cCOM4, rCOM4, "r")
myStrRedDarth2 = sprintf("Mass = %d",massRed2);
text(200,200,myStrRedDarth2,"Color","r")
hold off

%Blue Thresh
Blue2 = (RedLayer2<95) & (GreenLayer2>109) & (BlueLayer2>100);
BlueTater = uint8(Blue2)*255;
subplot(2,2,3)
image(BlueTater)
title("Blue Thresh")
xlabel("Rows")
ylabel("Cols")
colormap("gray")

%Blue Mass
massBlue2 = sum(BlueTater(:));
[r5, c5] = find(BlueTater);
rCOM5 = sum(r5(:)/size(r5,1));
cCOM5 = sum(c5(:)/size(c5,1));
hold on 
plot(cCOM5, rCOM5, "r")
myStrBlueTater1 = sprintf("Mass = %d",massBlue2);
text(300,400,myStrBlueTater1,"Color","b")
hold off

%Black Thresh
Black2 = (RedLayer2<140)& (GreenLayer2>0)&(BlueLayer2<55);
BlackTater = uint8(Black2)*255;
subplot(2,2,4)
image(BlackTater)
xlabel("Rows")
ylabel("Cols")
colormap("gray")

%Black Mass
massBlack2 = sum(BlackTater(:));
[r6, c6] = find(BlackTater);
rCOM6 = sum(r6(:)/size(r6,1));
cCOM6 = sum(c6(:)/size(c6,1));
hold on 
plot(cCOM6, rCOM6, "r")
myStrBlackTater = sprintf("Mass = %d",massBlack2);
text(200,150,myStrBlackTater,"Color","w")
hold off

    return;
%Mrs tater
elseif info == 3
subplot(2,2,1)
MrsTater = imread("PotatoHead_Mrs.jpg");
image(MrsTater)
title("Mrs.PotatoHead")
xlabel("Rows")
ylabel("Columns")
text(100,100,"Hello, would you like some donuts?")

RedLayer3 = MrsTater(:,:,1);
GreenLayer3 = MrsTater(:,:,2);
BlueLayer3 = MrsTater(:,:,3);

%Red Thresh
Red3 = (RedLayer3>175) & (GreenLayer3<100) & (BlueLayer3<99);
RedTater1 = uint8(Red3)*255;
subplot(2,2,2)
image(RedTater1)
title("Red Thresh")
xlabel("Rows")
ylabel("Cols")
colormap("gray")

%Red Mass
massRed3 = sum(RedTater1(:));
[r7, c7] = find(RedTater1);
rCOM7 = sum(r7(:)/size(r7,1));
cCOM7 = sum(c7(:)/size(c7,1));
hold on 
plot(cCOM7, rCOM7, "r")
myStrRedTater1 = sprintf("Mass = %d",massRed3);
text(200,200,myStrRedTater1,"Color","r")
hold off

%Blue Thresh
Blue3 = (RedLayer3<95) & (GreenLayer3>90) & (BlueLayer3>99);
BlueTater1 = uint8(Blue3)*255;
subplot(2,2,3)
image(BlueTater1)
title("Blue Thresh")
xlabel("Rows")
ylabel("Cols")
colormap("gray")

%Blue Mass
massBlue3 = sum(BlueTater1(:));
[r8, c8] = find(BlueTater1);
rCOM8 = sum(r8(:)/size(r8,1));
cCOM8 = sum(c8(:)/size(c8,1));
hold on 
plot(cCOM8, rCOM8, "r")
myStrBlueTater2 = sprintf("Mass = %d",massBlue3);
text(300,600,myStrBlueTater2,"Color","b")
hold off

%Black Thresh
Black3 = (RedLayer3<140)& (GreenLayer3>0)&(BlueLayer3>0);
MrsBlack = uint8(Black3)*255;
subplot(2,2,4)
image(MrsBlack)
xlabel("Rows")
ylabel("Cols")
colormap("gray")

%Black Mass
massBlack3 = sum(MrsBlack(:));
[r9, c9] = find(MrsBlack);
rCOM9 = sum(r9(:)/size(r9,1));
cCOM9 = sum(c9(:)/size(c9,1));
hold on 
plot(cCOM9, rCOM9, "r")
myStrBlackTater1 = sprintf("Mass = %d",massBlack3);
text(200,150,myStrBlackTater1,"Color","w")
hold off

    return;
end