# 短串散列接口草案

建议导入名为 `digest_city`。以下为讨论用伪签名，未承诺 K ABI。

```text
fingerprint_bytes(data, mode, seed, out) -> i64
hash64(data) -> u64
hash64_seeded(data, seed) -> u64
hash64_with_seeds(data, seed0, seed1) -> u64
hash32(data) -> u32
hex_digest(data, mode, seed, out) -> i64
city_diagnostic(error) -> const u8[:]
```

| 契约 | 含义 |
| --- | --- |
| 输入 | 字节序列与算法参数，首个夹具使用「为短串散列构造最小有效字节序列与算法参数，调用 fingerprint_bytes。对照组覆盖空输入、abc 和跨块边界输入」 |
| 成功 | 返回指纹或校验结果，可按[验收用例](ACCEPTANCE.md)复核 |
| 失败 | 保留错误分类和出错上下文。未知算法不得自动降级 |
| 生命周期 | 调用方持有输入。跨调用保存的数据须显式复制或转移所有权 |
