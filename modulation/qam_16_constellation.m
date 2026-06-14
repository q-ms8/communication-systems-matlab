%%clear

close all;
clear all;
clc;


%%
modorder = 16;
numbits = 20000;
srcbits = randi([0,1], numbits, 1);
modOut = qammod(srcbits, modorder, "InputType","bit");




SNR = 4;
chanOut = awgn(modOut , SNR);


% demodOut = aqmdemod()


scatterplot(chanOut)
scatterplot(modOut)























