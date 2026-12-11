---
description: 使用 VivaReel 视频换人/换脸功能（1 个源视频 + 1 张参考人脸图）并自动保存至画布与工作区
---

请加载 `vivareel-canvas` 技能，并帮助用户完成 VivaReel 视频换人任务：
1. 检查并确认用户提供的源视频与参考人脸图（本地文件先调 `create_upload_url` + `curl -T` 上传）。
2. 调用 `list_models(kind="video")` 确认支持 `character_replace` 的可用模型。
3. 调用 `replace_character` 提交视频换人任务，保存 `task_id` 与 `idempotency_key`。
4. 循环调用 `get_task(task_id=..., wait_seconds=20)` 直到完成，将视频下载到本地工作区，并返回本地路径、消耗积分与 `canvas_url`。

用户需求：$ARGUMENTS
