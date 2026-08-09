function [resmax,resstd]= myResultwithmean(X,Y,numclass)

maxIter = 20;

for iter = 1:maxIter
    indx = litekmeans(X,numclass,'MaxIter',100, 'Replicates',3);
    indx = indx(:);
    result(iter,:) = Clustering8Measure(Y,indx);
end
resmax = mean(result,1);
resstd = std(result,1);