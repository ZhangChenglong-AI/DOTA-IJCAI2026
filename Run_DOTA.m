clear;close all;clc;
warning off;

funName = "DOTA";
fprintf('Training %s\n',funName);

%%
addpath('.\measure\');
dataPath = '.\Data\';

dataName = '100leaves_Anchor';

load(strcat(dataPath,dataName));

max_iter = 20;

numClust=length(unique(Y));
numSample=length(Y);
numAnchor = size(Z{1},2);
numView=length(X);

S0 = Anchor_constructW_PKN(Zall,Xall,15,0);
P0 = constructW_PKN(Zall,15,0);

%% 100leaves
lambda = 1e-3;  beta = 1e2;

%% COIL100
% lambda = 1e-3; beta = 1e-2;

%%
fprintf('lambda %f beta %f \n',lambda, beta);

[Z, S, P, V] = DOTA(X, Z, S0, P0, numClust, lambda, beta, max_iter);

[resmax,resstd] = myNMIACCwithmean(V,Y,numClust);

fprintf('Acc %f NMI %f \n',resmax(1), resmax(2));




