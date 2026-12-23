# 竞彩智胜AI 第二阶段B：双目录基础版
- JC与BD独立存储、独立编号；同一真实比赛可分别存在两条销售记录。
- 当前仅支持人工核验CSV导入、导出和本地浏览器保存。
- 不自动访问或抓取官方系统；来源授权与接口可用性需另行确认。
- `source_registry.csv`登记来源；`verification_log.csv`记录字段级交叉核验。
- CSV解析为简化版，字段值中请勿放英文逗号。
## GitHub Pages更新
上传本项目 `index.html` 覆盖仓库根目录原文件；其余CSV与schema文件也可上传。Pages仍使用 main / root。
