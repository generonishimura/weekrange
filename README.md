# weekrange.sh

今週は何日〜何日？来週の火曜は何日？をターミナルからサッと確認できる bash スクリプト。
出力は自動でクリップボードにもコピーされます。

> macOS 専用（BSD `date -v` を使用）

## Usage

### 週の範囲（Mon〜Fri）

```bash
bash weekrange.sh              # 今週
bash weekrange.sh -b 1         # 先週〜今週
bash weekrange.sh -a 1         # 今週〜来週
bash weekrange.sh -b 2         # 2週前〜今週
bash weekrange.sh -ba 2        # 2週前〜2週後
```

```
2026/02/16~2026/02/20
```

### 特定の曜日の日付（`-d`）

```bash
bash weekrange.sh -d tue           # 今週の火曜日
bash weekrange.sh -d wed -b 1      # 先週〜今週の水曜日
bash weekrange.sh -d fri -a 1      # 今週〜来週の金曜日
bash weekrange.sh -d mon -ba 2     # 2週前〜2週後の毎月曜日
```

```
2026/02/17
```

曜日: `mon` `tue` `wed` `thu` `fri` `sat` `sun`

### 祝日データの取得（`--fetch-holidays`）

```bash
bash weekrange.sh --fetch-holidays        # 今年の祝日を取得
bash weekrange.sh --fetch-holidays 2027   # 指定年の祝日を取得
```

スクリプトと同じディレクトリに `holidays.txt` を生成します。

```
2026/01/01 元日
2026/01/12 成人の日
...
```

データソース: [holidays-jp API](https://github.com/holidays-jp/api)
