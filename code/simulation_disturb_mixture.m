%% 动态TOPSIS + 群评价动力系统仿真（完整版本 + 高区分度颜色）
clear; clc; close all;

%% 基本参数设置
N = 10;          % 目标数量
M = 4;           % 指标数量
K = 10;          % 评价者数量

T  = 30;
dt = 0.01;
t  = 0:dt:T;
Nt = length(t);

alpha = 2.0;
beta  = 1.0;

%% 通信拓扑：环形图
A = zeros(K,K);
for k = 1:K
    kp = mod(k,   K) + 1;
    km = mod(k-2, K) + 1;
    A(k,kp) = 1;
    A(k,km) = 1;
end

%% 构造时变决策矩阵 D(t) 的基础参数
rng(1);
base  = 0.5 + 0.5 * rand(N,M);        % 基础水平
amp   = 0.2 * rand(N,M);              % 初始振幅
omega = 0.2 + 0.4 * rand(N,M);        % 频率
phi   = 2*pi * rand(N,M);             % 初始相位

w = [0.3 0.3 0.2 0.2];
w = w / sum(w);
isBenefit = [1 1 0 0];

%% 为每个 d_ij 随机指定演化类型：1振荡 2衰减 3发散
modeType   = randi(3, N, M);          % 1=纯振荡, 2=衰减振荡, 3=发散振荡
gamma_dec  = 0.1 + 0.3 * rand(N,M);   % 衰减速率 约 0.1~0.4
gamma_grow = 0.02 + 0.05 * rand(N,M); % 增长速率 约 0.02~0.07

%% 初始化状态
X = 0.5 + 0.1*randn(N,K);

X_hist = zeros(N,K,Nt);
U_hist = zeros(N,Nt);
V_hist = zeros(N,Nt);

%% 主循环
for it = 1:Nt
    tt = t(it);

    %% 1. 当前 D(t) —— 振荡 / 衰减 / 发散 随机混合
    % 基础振荡
    base_osc = sin(omega * tt + phi);

    % 三种类型分别计算
    D_osc   = base  + amp .* base_osc;                             % 纯振荡
    D_decay = base  + amp .* exp(-gamma_dec  * tt) .* base_osc;    % 衰减振荡
    D_grow  = base  + amp .* exp( gamma_grow * tt) .* base_osc;    % 发散振荡（幅值缓慢增大）

    % 按照 modeType 组装最终 D
    D = zeros(N,M);
    D(modeType == 1) = D_osc(modeType == 1);
    D(modeType == 2) = D_decay(modeType == 2);
    D(modeType == 3) = D_grow(modeType == 3);

    % 保证非负
    D(D<0) = 0;

    %% 2. TOPSIS 计算 u_i(t)
    R = zeros(N,M);
    for j = 1:M
        denom = sqrt(sum(D(:,j).^2) + eps);
        R(:,j) = D(:,j) / denom;
    end
    V = R .* repmat(w, N, 1);

    v_plus  = zeros(1,M);
    v_minus = zeros(1,M);
    for j = 1:M
        if isBenefit(j)
            v_plus(j)  = max(V(:,j));
            v_minus(j) = min(V(:,j));
        else
            v_plus(j)  = min(V(:,j));
            v_minus(j) = max(V(:,j));
        end
    end

    S_plus  = zeros(N,1);
    S_minus = zeros(N,1);
    for i = 1:N
        S_plus(i)  = sqrt(sum((V(i,:) - v_plus ).^2));
        S_minus(i) = sqrt(sum((V(i,:) - v_minus).^2));
    end

    u = S_minus ./ (S_plus + S_minus + eps);
    U_hist(:,it) = u;

    %% 3. 动力学更新
    consensus = zeros(N,K);
    for k = 1:K
        for j = 1:K
            if A(k,j)
                consensus(:,k) = consensus(:,k) + A(k,j) * (X(:,j) - X(:,k));
            end
        end
    end

    U_mat = repmat(u,1,K);
    dX = -alpha*(X - U_mat) + beta * consensus;

    X_hist(:,:,it) = X;

    for i = 1:N
        e = X(i,:) - u(i);
        V_hist(i,it) = 0.5 * sum(e.^2);
    end

    if it < Nt
        X = X + dt * dX;
    end
end

%% 稳态均值
X_final = X_hist(:,:,end);
x_star = mean(X_final,2);
V_total = sum(V_hist,1);

%% 图 1：动态输入 u_i(t)（已启用 turbo 高区分度颜色）
figure;
colororder(turbo(N));     % ★ 高区分度调色板
plot(t, U_hist', 'LineWidth', 2);
xlabel('t'); ylabel('u_i(t)');
title('动态 TOPSIS 输入 u_i(t)');
grid on;
legend(arrayfun(@(i)sprintf('目标 %d',i),1:N,'UniformOutput',false), ...
       'Location','bestoutside');

%% 图 2：10个目标全部状态追踪图，每个目标一张独立图
for i_plot = 1:N
    Xi_t = squeeze(X_hist(i_plot,:,:)); % K × Nt
    x_mean_t = mean(Xi_t,1);
    u_i_t = U_hist(i_plot,:);

    figure;
    hold on;
    plot(t, Xi_t, 'LineWidth', 0.8);
    plot(t, x_mean_t, 'k', 'LineWidth', 2);
    plot(t, u_i_t, '--', 'LineWidth', 2);
    xlabel('t');
    ylabel(sprintf('x_{i=%d,k}(t)', i_plot));
    title(sprintf('目标 %d 的状态追踪与共识', i_plot));
    legend([arrayfun(@(k)sprintf('k=%d',k),1:K,'UniformOutput',false), ...
            {'群均值','输入 u_i(t)'}], 'Location','bestoutside');
    grid on; hold off;
end

%% 图 3：误差能量
figure;
subplot(2,1,1);
plot(t, V_hist', 'LineWidth', 1.0);
xlabel('t'); ylabel('V_i(t)');
title('各目标追踪误差能量');
grid on;

subplot(2,1,2);
plot(t, V_total, 'LineWidth', 1.5);
xlabel('t'); ylabel('V_{total}(t)');
title('总误差能量');
grid on;

%% 图 4：稳态排序柱状图（从大到小排序）
[x_sorted, idx_sorted] = sort(x_star,'descend');

figure;
bar(x_sorted);
xlabel('排序序号'); ylabel('x_i^*');
title('稳态评价结果 x_i^*');
grid on;
set(gca,'XTick',1:N,'XTickLabel',arrayfun(@(i)sprintf('目标%d',i),idx_sorted,'UniformOutput',false));
xtickangle(45);

%% 排序输出
fprintf('\n=== 稳态排序（从大到小） ===\n');
fprintf('名次\t目标\tx_i^*\n');
for r = 1:N
    fprintf('%d\t%d\t%.4f\n',r, idx_sorted(r), x_sorted(r));
end
