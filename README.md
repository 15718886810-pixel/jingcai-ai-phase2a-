# 竞彩智胜 AI｜第二阶段A：官方赛事目录

## 当前版本
这是一个可在手机浏览器使用的静态赛事目录页面，支持：
- CSV 导入与导出
- 搜索、状态筛选
- 使用 official_id 去重（相同编号覆盖）
- 浏览器 localStorage 本地保存
- 演示数据（明确标记为非真实赛事）

## 重要限制
1. 当前不自动连接或抓取中国体育彩票官方赛事数据。
2. GitHub Pages 只托管静态网页，不提供云端数据库或多设备同步。
3. 数据保存在当前浏览器本地；清理浏览器数据可能丢失，请定期导出 CSV。
4. “目录完整”只检查赛事基本字段，不代表预测数据充分，也不代表可投注。
5. CSV 当前按简单逗号分列，请避免字段内容本身包含逗号。

## iPhone 免费部署（GitHub Pages）
1. 将本仓库文件上传到 GitHub 仓库根目录，至少上传 `index.html`。
2. 打开仓库 Settings → Pages。
3. 在 Build and deployment 中选择 Deploy from a branch。
4. Branch 选择 `main`，目录选择 `/ (root)`，点击 Save。
5. 等待发布完成，访问 GitHub Pages 显示的网址。

## CSV 字段
`official_id,league,kickoff_beijing,home_team,away_team,source_url,status,data_note`

status 可用值：`scheduled`、`live`、`finished`、`postponed`。

## 数据库结构
`schema.sql` 为后续 SQLite/API 阶段的表结构参考；GitHub Pages 不会执行此 SQL。
