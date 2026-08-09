%--------------------------------------------------------------------------
% Fast Spectral Clustering for Bipartite Graph (Anchor-based)
% S: m x n Anchor-Sample adjacency matrix (m << n)
% n_clusters: number of groups
%--------------------------------------------------------------------------
function [kerNS] = FastSpectralClustering(S, n_clusters)
    stream = RandStream.getGlobalStream;
    reset(stream);
    warning off;

    [m, n] = size(S); 
    
    Dx = sum(S, 2); 
    Dy = sum(S, 1);
    
    Dx_inv_sqrt = 1 ./ sqrt(Dx + eps);
    Dy_inv_sqrt = 1 ./ sqrt(Dy + eps);
    

    S_tilde = bsxfun(@times, S, Dy_inv_sqrt);     
    S_tilde = bsxfun(@times, S_tilde, Dx_inv_sqrt); 
    
    B = S_tilde * S_tilde'; 
    
    [U, Sigma_Square] = eigs(B, n_clusters); 
    
    Sigma = sqrt(diag(Sigma_Square));
    V = S_tilde' * U * diag(1 ./ (Sigma + eps));
    
    V_norm = sqrt(sum(V.^2, 2));
    kerNS = bsxfun(@rdivide, V, V_norm + eps);
    
end