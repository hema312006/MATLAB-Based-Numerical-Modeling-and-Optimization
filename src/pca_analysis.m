function [Z_pca, explained_var] = pca_analysis(X_sim)
% PCA_ANALYSIS Performs Principal Component Analysis on trajectory data
%
% Mathematical Model (Semester 3 - PCA):
%   X = U*Σ*V^T
%   Principal components = columns of V
%   Dimensionality reduction: Z = X*V(:,1:k)

    % Center the data
    X_centered = X_sim - mean(X_sim);
    
    % Perform SVD for PCA
    [U, S, V] = svd(X_centered, 'econ');
    
    % Compute explained variance
    eigenvals = diag(S).^2 / (size(X_sim, 1) - 1);
    explained_var = 100 * eigenvals / sum(eigenvals);
    
    % Project onto first 2 principal components
    Z_pca = X_centered * V(:, 1:2);
    
    % Plot results
    figure('Name', 'PCA Analysis', 'Position', [100 100 1200 400]);
    
    subplot(1,3,1);
    bar(explained_var);
    xlabel('Principal Component'); ylabel('Variance Explained (%)');
    title('Explained Variance');
    grid on;
    
    subplot(1,3,2);
    scatter(Z_pca(:,1), Z_pca(:,2), 20, 'filled');
    xlabel('PC1'); ylabel('PC2');
    title('PCA Projection');
    grid on;
    
    subplot(1,3,3);
    biplot(V(:,1:2), 'Scores', Z_pca);
    title('PCA Biplot');
    
    saveas(gcf, 'results/pca_analysis.png');
end
