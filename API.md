# 并发交错重放接口草案

建议导入名为 `test_race`。以下为讨论用伪签名，未承诺 K ABI。

```text
replay_schedule(input, options) -> Result
race_diagnostic(error) -> Diagnostic
```

| 契约 | 含义 |
| --- | --- |
| 输入 | 测试样例与运行配置，首个夹具使用「为并发交错重放构造最小有效测试样例与运行配置，调用 replay_schedule。对照组覆盖一例成功、一例预期失败」 |
| 成功 | 返回判定和失败报告，可按[验收用例](ACCEPTANCE.md)复核 |
| 失败 | 保留错误分类和出错上下文。内部错误不得记为用例通过 |
| 生命周期 | 调用方持有输入。跨调用保存的数据须显式复制或转移所有权 |
