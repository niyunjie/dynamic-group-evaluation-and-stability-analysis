clc; clear; close all;

%% 时间参数
t = 0:0.01:30;

%% 公共参数
bij  = 0.5;        % 基值
aij  = 0.3;        % 振幅
omega = 1.2;       % 角频率
phi  = pi/6;       % 相位
lambda = 0.08;     % 收敛/发散指数

%% =======================
%% 1️⃣ 纯振荡型
d1 = bij + aij * sin(omega * t + phi);

figure;
plot(t, d1, 'LineWidth', 2);
grid on;
title('振荡型');
xlabel('t');
ylabel('d_{ij}(t)');

%% =======================
%% 2️⃣ 收敛振荡型
d2 = bij + aij * exp(-lambda * t) .* sin(omega * t + phi);

figure;
plot(t, d2, 'LineWidth', 2);
grid on;
title('收敛型');
xlabel('t');
ylabel('d_{ij}(t)');

%% =======================
%% 3️⃣ 发散振荡型
d3 = bij + aij * exp(lambda * t) .* sin(omega * t + phi);

figure;
plot(t, d3, 'LineWidth', 2);
grid on;
title('发散型');
xlabel('t');
ylabel('d_{ij}(t)');
