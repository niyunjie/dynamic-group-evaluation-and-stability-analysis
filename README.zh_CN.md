# 动态 TOPSIS 驱动的群体评价动力系统

_A course paper inspired by dynamical systems, consensus, and Lyapunov stability._

这是我在《决策与群决策》课程中完成的一篇课程论文。  
更准确地说，它是我在上过《动力系统稳定性》和《决策与群决策》这两门课之后的突发奇想：我想做的不是一次静态排序，而是：

> 当评价对象本身随时间变化，而且评价者之间还会互相影响时，群体评价能不能被建模成一个连续时间动力系统？

围绕这个问题，我构建了一个由动态 TOPSIS 输入驱动、并带有一致性耦合项的群体评价模型，进一步讨论了它的稳定性，并用数值仿真去验证系统行为。

## 论文信息

- 课程：决策与群决策
- 作者：倪蕴杰
- 学号：1320231081
- 学院：自动化学院
- 指导教师：侯福均教授
- 课程论文全文（中文）：
  - [PDF 版本](paper/dynamic-topsis-group-evaluation.pdf)

<p align="center">
  <img src="assets/previews/paper-cover_cn.png" alt="paper cover" width="46%" />
  <img src="assets/previews/paper-abstract_cn.png" alt="paper abstract" width="46%" />
</p>

## 结论：这篇课程论文中我最想表达的内容

- 将群体评价问题写成**连续时间动力系统**；
- 把动态 TOPSIS 生成的时变输入与群体一致性机制统一到同一个连续时间模型中；
- 使用**Lyapunov 方法**去分析稳定性；
- 系统是怎样演化、为什么会稳定、不同输入模式为什么会导致不同结果。

## 我为什么会这样想？

平时接触到的很多多属性决策方法，例如：AHP、TOPSIS，默认面对的都是一个比较静态的问题：

- 指标值给定；
- 评价时刻固定；
- 各评价者意见最后汇总成一个结果。

我认为很多真实系统并不是这样的，静态的评价方式有些过于简化了。

我认为：

1. 一个目标的收益、成本、风险，不会在整个评价过程中保持不变。
2. 评价者之间不是完全独立的，讨论、参考和相互影响会产生影响。
3. 如果外部环境在变化、内部判断也在协调，那么最后就不应该只被看成一次静态的结果。

所以我的问题是：

**群体评价能不能被理解成一个“受外部输入驱动、同时又具有内部耦合结构”的动态系统？**

这就是这篇课程论文最核心的出发点。

## 方法：我具体做了什么

### 1. 构造时变外部输入

不直接使用静态决策矩阵，而是先构造了随时间变化的决策矩阵 `D(t)`，再通过标准化、加权和动态 TOPSIS，得到每个目标在每个时刻对应的输入 `u_i(t)`。

这样做之后，TOPSIS 在这里就不只是一个“最后排序工具”，而是变成了系统的**外部驱动信号生成器**。

<p align="center">
  <img src="assets/diagrams/dynamic-topsis-flowchart.svg" alt="dynamic topsis flowchart" width="78%" />
</p>

### 2. 将群体评价看成一个连续时间模型

存在目标 `i` 和评价者 `k`，评价状态记作 `x_i^(k)(t)`。  
然后让它同时受到两种作用：

- 向动态 TOPSIS 输入 `u_i(t)` 靠近；
- 与其他评价者逐步达成一致。

模型形式写成：

```text
d x_i^(k)(t) / dt
= -alpha * (x_i^(k)(t) - u_i(t))
  + beta * sum_j a_kj * (x_i^(j)(t) - x_i^(k)(t))
```

其中：

- 第一项是 tracking term；
- 第二项是 consensus term。

这意味着群体评价不是一次性完成的，而是一个持续演化的过程：

- 一边跟踪外部变化；
- 一边在内部形成共识。

<p align="center">
  <img src="assets/diagrams/interaction-mechanism.svg" alt="interaction mechanism" width="48%" />
  <img src="assets/diagrams/feedback-system.svg" alt="feedback system" width="48%" />
</p>

<p align="center">
  <img src="assets/diagrams/group-evaluation-system.svg" alt="group evaluation system" width="70%" />
</p>

### 3. 稳定性分析

如果只做到数值仿真这一步，其实最多只能说明“这个模型在这些参数下跑起来了”。  
但我认为更重要的是：

**为什么它会稳定？在什么条件下稳定？这种稳定到底意味着什么？**

所以我进一步构造了 Lyapunov 函数，去分析系统在连通通信拓扑和正增益参数条件下的稳定性。

我认为这一步是整篇课程论文里最重要的部分之一。

## 数值仿真：是怎么实现的

为了观察系统在不同外部环境下的表现，我设置了四类时变输入：

- 振荡型：周期性波动
- 收敛型：初期有波动，但逐渐趋于平稳
- 发散型：振幅随时间逐步增大
- 混合型：不同目标采用不同动态模式

实验中使用的主要参数为：

- 目标数量 `N = 10`
- 指标数量 `M = 4`
- 评价者数量 `K = 10`
- 权重 `w = [0.3, 0.3, 0.2, 0.2]`
- 指标类型 `J = [1, 1, 0, 0]`
- 追踪增益 `alpha = 2.0`
- 共识增益 `beta = 1.0`
- 通信拓扑：环形图

<p align="center">
  <img src="assets/results/pattern-oscillatory.svg" alt="oscillatory pattern" width="31%" />
  <img src="assets/results/pattern-convergent.svg" alt="convergent pattern" width="31%" />
  <img src="assets/results/pattern-divergent.svg" alt="divergent pattern" width="31%" />
</p>

## 结果：

### 1. 系统整体表现出清楚的 tracking + consensus 结构

在不同输入场景下，各评价者的状态都会向外部输入靠近，同时在一致性作用下彼此收敛。  
这说明这个模型不是简单把两种机制拼接起来，而是真的形成了统一的系统行为。

### 2. 不同输入模式会改变系统轨迹，也会改变最终排序

这一点我觉得非常重要。  
系统虽然整体可稳定，但不同的时变输入依然会塑造不同的状态轨迹和稳态结果。

这说明动态环境影响的不只是过程，也会影响结论本身。

### 3. 稳定性分析和数值现象基本一致

从 Lyapunov 量和状态响应来看，理论分析与数值仿真是基本对得上的。  

## 结果图

### 振荡型输入

这一组图对应的是持续周期波动的外部环境，可以看到系统在波动输入下仍然保持了清晰的跟踪和一致性结构。

<p align="center">
  <img src="assets/results/oscillatory-input.svg" alt="oscillatory input" width="48%" />
  <img src="assets/results/oscillatory-consensus.svg" alt="oscillatory consensus" width="48%" />
</p>
<p align="center">
  <img src="assets/results/oscillatory-energy.svg" alt="oscillatory energy" width="48%" />
  <img src="assets/results/oscillatory-ranking.svg" alt="oscillatory ranking" width="48%" />
</p>

### 收敛型输入

这一组图展示的是输入扰动逐步减弱的情形，系统状态也相应更快地收敛到平稳结构。

<p align="center">
  <img src="assets/results/convergent-input.svg" alt="convergent input" width="48%" />
  <img src="assets/results/convergent-consensus.svg" alt="convergent consensus" width="48%" />
</p>
<p align="center">
  <img src="assets/results/convergent-energy.svg" alt="convergent energy" width="48%" />
  <img src="assets/results/convergent-ranking.svg" alt="convergent ranking" width="48%" />
</p>

### 发散型输入

这一组图对应的是扰动幅度逐步增大的输入环境，它更能体现系统在强时变输入下的跟踪特性与排序敏感性。

<p align="center">
  <img src="assets/results/divergent-input.svg" alt="divergent input" width="48%" />
  <img src="assets/results/divergent-consensus.svg" alt="divergent consensus" width="48%" />
</p>
<p align="center">
  <img src="assets/results/divergent-energy.svg" alt="divergent energy" width="48%" />
  <img src="assets/results/divergent-ranking.svg" alt="divergent ranking" width="48%" />
</p>

### 混合型输入

这一组图展示了不同目标对应不同动态模式的情况，也更接近我理解中的复杂系统环境。

<p align="center">
  <img src="assets/results/hybrid-input.svg" alt="hybrid input" width="48%" />
  <img src="assets/results/hybrid-consensus.svg" alt="hybrid consensus" width="48%" />
</p>
<p align="center">
  <img src="assets/results/hybrid-energy.svg" alt="hybrid energy" width="48%" />
  <img src="assets/results/hybrid-ranking.svg" alt="hybrid ranking" width="48%" />
</p>


## 仓库结构

```text
.
├─ README.md
├─ paper/
│  └─ dynamic-topsis-group-evaluation.pdf
├─ assets/
│  ├─ diagrams/
│  ├─ previews/
│  └─ results/
├─ code/
└─ figure/
```

- `paper/` 里放课程论文 PDF；
- `assets/` 里放 README 使用的图片；
- `code/` 里放 MATLAB 仿真代码和原始结果；
- `figure/` 里保留原始示意图文件。

## 如何复现

可以直接查看或运行 `code/` 目录下的 MATLAB 脚本，例如：

- `code/simulation_disturb_period.m`
- `code/simulation_disturb_en.m`
- `code/simulation_disturb_ep.m`
- `code/simulation_disturb_mixture.m`

对应不同类型的动态输入场景。

## 如果继续做下去

如果以后继续沿着这篇课程论文背后的思路往下推进，我会比较想做这些方向：

- 引入自适应或学习型权重；
- 研究时变通信拓扑；
- 讨论更一般输入条件下的稳定性；
- 把模型放到更真实的协同决策或多主体系统场景里。
- 引入真实的数据

## 最后说明

我感觉这个思路不是很完善，还有很多可以提高的地方，不过很有意思。
如果你对这类问题感兴趣，也欢迎交流，直接发issue就行。

