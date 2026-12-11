---
description: 使用 VivaReel 站内积分生成画布视频（文生/首帧/首尾帧/参考生视频）并同步落入画布与工作区
---

请加载 `vivareel-canvas` 技能，并帮助用户完成 VivaReel 视频生成任务：
1. 调用 `list_models(kind="video")` 确认可用视频模型与支持的能力（`text_to_video` / `first_frame` / `flf2v` / `image_reference`）。
2. 如用户提供了本地首帧图、尾帧图、参考视频或参考音频，先通过 `create_upload_url` + `curl -T` 上传获取 `public_url`。
3. 必要时调用 `estimate_points` 告知用户预估消耗积分，再调用 `generate_video` 提交任务。
4. 循环调用 `get_task(task_id=..., wait_seconds=20)` 直到完成，将视频下载到本地工作区，并返回本地路径、消耗积分与 `canvas_url`。

用户需求：$ARGUMENTS
