# 量化系统 — 财联社焦点复盘采集

抓取财联社焦点复盘，使用 RapidOCR 识别图表，提取热点板块、焦点股、涨停板块及其归因。

## 日常增量更新

在项目根目录执行：

```powershell
python -m pip install requests rapidocr-onnxruntime Pillow numpy
python update_cls_data.py
```

Windows 也可以双击 `run_update.bat`。更新从 `data/cls_review_daily.json` 的最新日期继续，检查最近三个分页，按日期追加到本地 JSON。暂时隔了较多交易日时，需要扩大分页范围。日志保存在 `logs/`。

## 采集与解析入口

- `cls_py/cls_review_spider.py` 抓取专题列表、文章正文和图表，输出原始 JSON 和 CSV。
- `cls_py/cls_parse_daily.py` 从原始采集结果提取结构化日报。
- `data/cls_review_daily.json` 存放增量更新后的日报，每条包含 `hot_topics`、`focus_stocks` 和 `limit_up_sectors`。

## License

MIT
