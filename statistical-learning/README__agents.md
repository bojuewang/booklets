**Email:** bojue.math@gmail.com\
**Version:** 1.0.9\
**Last Updated:** 2026-11-30 00:25:20

# Statistical Learning 智能体使用指南

## 量化模型实验表

其他项目引用本册时, 可在项目中引用 `bojuewang/booklets` 的 `statistical-learning/README__agents.md#量化模型实验表`, 并复制下方 Markdown 模板. `pppr` (predictor predicting prediction response) 对应表中间的四列, 各列的含义沿用手册中的[预测接口](booklet.md#pppr).

表头是固定的七个键, 每个单元格是该实验在对应键下的值. 每行记录一个量化模型在一组实验设定下的结果. 每做一次实验就追加一行. 同一模型改动时间范围, 资产范围, 特征, 预测规则或评估设定后重新运行, 也另记一行. 需要查阅完整配置或产物时, 可在对应单元格中链接到项目内的实验记录.

| 键 | 填写内容 |
| --- | --- |
| `time` | `trn`, `val`, `tst` 分别为训练, 验证和样本外测试日期范围, 起止日均计入. |
| `instruments` | `market` 为市场, `index` 为标的范围, `membership` 为成分股取用规则. |
| `predictor` | `feature` 为输入特征, `t` 为回看窗口. |
| `predicting` | `model` 为模型, 如普通最小二乘 OLS. `fit` 为拟合阶段, `refit` 为重拟合频率. |
| `prediction` | `output` 为模型输出, `t` 为预测期限, `at` 为生成时点. 可链接预测产物. |
| `response` | `target` 为实际响应, `t` 为响应期限, `window` 为收益计算区间, `price` 为价格口径. |
| `score` | `rank_ic`, `net_sharpe` 为运行结果, `score` 为按下方规则计算的综合评分. |

单元格写作 `key`=Value. 键统一用小写并加反引号, 等号和值写在反引号外, 英文值使用已有的全大写缩写或简短短语. 多项以逗号分隔. 日期范围用 YYYY-MM-DD..YYYY-MM-DD, TD 表示交易日. PIT 表示按各预测日当时可知的指数成分取样.

### 可复制模板

```markdown
| `time` | `instruments` | `predictor` | `predicting` | `prediction` | `response` | `score` |
| --- | --- | --- | --- | --- | --- | --- |
```

### `score` 定义

从 `tst` 运行结果取两项指标. `rank_ic` 为每日预测与同期限实际响应的横截面 Spearman 相关系数在测试期的均值. `net_sharpe` 为按项目约定的收益, 成本及年化口径计算的扣费后年化 Sharpe 比率. 比较实验时使用相同的评分公式和指标口径.

$$
\begin{aligned}
\mathrm{ic\_points}
&= 100\,\mathop{\mathrm{clip}}\left(\frac{\mathrm{rank\_ic}}{0.10}, 0, 1\right), \\
\mathrm{sharpe\_points}
&= 100\,\mathop{\mathrm{clip}}\left(\frac{\mathrm{net\_sharpe}}{2.00}, 0, 1\right), \\
\mathrm{score}
&= \frac{\mathrm{ic\_points} + \mathrm{sharpe\_points}}{2}.
\end{aligned}
$$

`clip` 将数值限制在给定区间. 两项各占一半, 满分阈值分别为 `rank_ic`=0.10 和 `net_sharpe`=2.00, 综合分范围为 $[0,100]$. 任一指标缺失时, 填 `score`=NA.

### Worked Example

This is a hypothetical U.S. equity experiment. With `rank_ic`=0.076 and `net_sharpe`=1.36, the scoring formula gives `ic_points`=76, `sharpe_points`=68, and `score`=72.

| `time` | `instruments` | `predictor` | `predicting` | `prediction` | `response` | `score` |
| --- | --- | --- | --- | --- | --- | --- |
| `trn`=2022-01-01..2023-12-31, `val`=2024-01-01..2024-06-30, `tst`=2024-07-01..2024-12-31 | `market`=U.S. equities, `index`=S&P 500 constituents, `membership`=PIT | `feature`=Trailing cumulative return, `t`=20-trading-day lookback, `price`=Adjusted closing prices | `model`=OLS, `fit`=Training phase, `refit`=None | `output`=Predicted return, `t`=5-trading-day horizon, `at`=After market close | `target`=Forward return, `t`=5-trading-day horizon, `window`=Close-to-close return, `price`=Adjusted closing prices | `rank_ic`=0.076, `net_sharpe`=1.36, `score`=72 |
