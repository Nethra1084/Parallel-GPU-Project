clc;
clear;

% Input Data
A = [1.2, 2.5, 3.1, 4.0, 5.6];
B = [0.8, 1.5, 2.9, 3.0, 4.4];

%% CPU Computation
C_cpu = A + B;

%% Display CPU Results
disp('--- CPU Outputs ---');
for i = 1:5
    fprintf('%f + %f = %f\n', A(i), B(i), C_cpu(i));
end

%% Try GPU Computation
try
    A_gpu = gpuArray(A);
    B_gpu = gpuArray(B);

    C_gpu = A_gpu + B_gpu;

    % Bring back to CPU
    C_result = gather(C_gpu);

    disp('--- GPU Outputs ---');
    for i = 1:5
        fprintf('%f + %f = %f\n', A(i), B(i), C_result(i));
    end

catch
    disp('GPU not available. CPU results are used.');
end

%% Floating-Point Precision Check
x = 0.1 + 0.2;
y = 0.3;

disp('--- Floating Point Check ---');
fprintf('0.1 + 0.2 = %.17f\n', x);
fprintf('0.3       = %.17f\n', y);

if x == y
    disp('Values are equal');
else
    disp('Values are NOT equal due to floating-point precision');
end
