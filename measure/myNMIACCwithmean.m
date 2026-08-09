function [resmax resstd]= myNMIACCwithmean(U,Y,numclass)

stream = RandStream.getGlobalStream;
reset(stream);

norm_U = sqrt(sum(U.^2, 2));
U_normalized = bsxfun(@rdivide, U, norm_U + eps);
maxIter = 20;

for iter = 1:maxIter
    indx = kmeans(U_normalized, numclass, 'maxiter', 100, 'replicates', 3, 'EmptyAction', 'singleton');
    result(iter,:) = Clustering8Measure(Y,indx);
end
resmax = mean(result,1);
resstd = std(result,1);