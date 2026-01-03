function [filtered_signal, noisy_signal] = signal_filtering(thrust_profile)
% SIGNAL_FILTERING Filters sensor noise using Fourier Transform
%
% Mathematical Model (Semester 2 - Fourier Transform):
%   FFT: Y = FFT(signal)
%   Filter: Y(|Y| < threshold) = 0
%   IFFT: filtered = IFFT(Y)

    % Add noise to thrust profile
    noisy_signal = thrust_profile + randn(size(thrust_profile)) * 500;
    
    % Apply FFT
    Y = fft(noisy_signal);
    
    % Filter low-magnitude frequencies
    threshold = max(abs(Y)) * 0.1;
    Y(abs(Y) < threshold) = 0;
    
    % Inverse FFT
    filtered_signal = real(ifft(Y));
    
    % Plot results
    figure('Name', 'Signal Filtering', 'Position', [100 100 1200 400]);
    
    subplot(1,3,1);
    plot(noisy_signal, 'r-', 'LineWidth', 1);
    xlabel('Sample'); ylabel('Amplitude');
    title('Noisy Signal');
    grid on;
    
    subplot(1,3,2);
    plot(abs(Y), 'b-', 'LineWidth', 1);
    xlabel('Frequency'); ylabel('Magnitude');
    title('FFT Spectrum');
    grid on;
    
    subplot(1,3,3);
    plot(filtered_signal, 'g-', 'LineWidth', 2);
    xlabel('Sample'); ylabel('Amplitude');
    title('Filtered Signal');
    grid on;
    
    saveas(gcf, 'results/signal_filtering.png');
end
