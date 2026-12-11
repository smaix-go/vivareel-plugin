---
description: 使用 VivaReel 站内积分生成画布图片并保存到本地工作区与 VivaReel 画布
---

请加载 `vivareel-canvas` 技能，并帮助用户完成 VivaReel 图片生成任务：
1. 调用 `list_models(kind="image")` 确认可用生图模型（`is_available == true`）。
2. 如用户提供了本地参考图，先通过 `create_upload_url` + `curl -T` 上传获取 `public_url`。
3. 调用 `generate_image`（未指定画布时省略 `project_id`），保存 `task_id` 与 `idempotency_key`。
4. 循环调用 `get_task(task_id=..., wait_seconds=20)` 直到完成，将成品下载到本地工作区，并返回本地路径、消耗积分与 `canvas_url`。

用户需求：$ARGUMENTS
