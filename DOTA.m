function [Z, S, P, V] = DOTA(X, Z, S0, P0, numClust, lambda, beta, maxiter)
% DOTA Dual-topology learning with adaptive anchors for multi-view clustering.
%
% Syntax:
%   [Z, S, P, V] = DOTA(X, Z, S0, P0, numClust, lambda, beta, maxiter)
%
% Inputs:
%   X        - 1-by-numView cell; X{v} is d_v-by-n sample matrix.
%   Z        - 1-by-numView cell; Z{v} is d_v-by-m initial anchor matrix.
%   S0       - m-by-n initial sample-anchor bipartite graph.
%   P0       - m-by-m initial anchor-anchor graph.
%   numClust - Number of clusters.
%   lambda   - Weight of the anchor topology regularization term.
%   beta     - Weight of the prior consistency term.
%   maxiter  - Maximum number of optimization iterations.
%
% Outputs:
%   Z        - Updated view-specific anchor matrices.
%   S        - Learned sample-anchor bipartite graph.
%   P        - Learned anchor-anchor graph.
%   V        - Learned sample embedding used for K-means clustering.

numView = length(X);
[m, ~] = size(S0);

% Initialization.
alpha = ones(1, numView) / numView;
S = S0;
P = P0;
E = S0 * S0';

P = (P + P') / 2;
Lp = diag(sum(P, 2)) - P;

obj = zeros(maxiter, 1);

% Alternating optimization.
for iter = 1:maxiter
    M_inv = inv(S * S' + 2 * lambda * Lp + 1e-6 * eye(m));

    for v = 1:numView
        Z{v} = X{v} * S' * M_inv;
    end

    Left_Matrix = beta * eye(m);
    Right_Matrix = beta * S0;

    for v = 1:numView
        Left_Matrix = Left_Matrix + (alpha(v)^2) * (Z{v}' * Z{v});
        Right_Matrix = Right_Matrix + (alpha(v)^2) * (Z{v}' * X{v});
    end

    S_star = Left_Matrix \ Right_Matrix;

    for i = 1:m
        S(i, :) = EProjSimplex_new(S_star(i, :)', 1)';
    end

    Dist_Z_weighted = zeros(m, m);
    for v = 1:numView
        Dist_Z_weighted = Dist_Z_weighted + (alpha(v)^2) * L2_distance_1(Z{v}, Z{v});
    end

    D = lambda * Dist_Z_weighted;
    P_star = E - (1 / (2 * beta)) * D;
    P_star(logical(eye(m))) = -1e10;

    for i = 1:m
        P(i, :) = EProjSimplex_new(P_star(i, :)', 1)';
    end

    P(logical(eye(m))) = 0;
    P = (P + P') / 2;
    Lp = diag(sum(P, 2)) - P;

    h = zeros(1, numView);
    for v = 1:numView
        Rec_Term = norm(X{v} - Z{v} * S, 'fro')^2;
        Topo_Term = lambda * trace(Z{v} * Lp * Z{v}');
        h(v) = Rec_Term + Topo_Term;
    end

    h_inv = 1 ./ (h + eps);
    alpha = h_inv / sum(h_inv);

    term_rec = 0;
    for v = 1:numView
        term_rec = term_rec + (alpha(v)^2) * h(v);
    end
    term_prior = beta * (norm(P - E, 'fro')^2 + norm(S - S0, 'fro')^2);

    obj(iter) = term_rec + term_prior;

    if iter > 1 && abs((obj(iter-1) - obj(iter)) / obj(iter-1)) < 1e-5
        break;
    end
end

% Spectral embedding recovery from the learned bipartite graph.
V = FastSpectralClustering(S, numClust);

end
