---
name: vivareel-canvas
description: 使用 VivaReel 站内积分在远程画布中进行 AI 生图、生视频、视频换人与生音频创作，并自动落盘到本地工作区与 VivaReel 画布节点。
---

# VivaReel Canvas & Points 创作指南

当用户请求生成图片、视频、视频换脸/换人、音频或管理 VivaReel 画布时，严格遵循以下步骤：

## 1. 模型与积分预检查
- 首次生成或不确定可用模型时，先调用 `list_models(kind=...)` 检查模型列表，**仅选择 `is_available == true` 的模型**；若目标模型要求更高会员等级（`is_available == false`），清晰告知用户所需的 `min_tier`（VIP/SVIP）或推荐其他可用模型。
- 必要时调用 `get_points_balance()` 与 `estimate_points(...)`，在提交生成前向用户告知预估消耗积分。

## 2. 画布归属解析（无摩擦体验）
- 用户明确指定了画布名称时：先调用 `list_canvas_projects(keyword=...)` 查找匹配的 `project_id`；若未找到，可直接将 `project_name` 传给生成工具（或调用 `create_canvas_project`）自动新建。
- 用户未提及任何画布或项目 ID 时：**直接省略 `project_id` 与 `project_name`**，由服务端自动放入用户的默认画布「VivaReel 创作」。

## 3. 本地参考素材直传（支持跨平台与无终端降级）
当用户提供本地图片、视频或音频文件路径作为参考素材时：
1. 若当前客户端具备本地命令执行能力：
   - 调用 `create_upload_url(filename=..., content_type=..., media_kind=...)` 获取 `put_url` 与 `public_url`。
   - 按当前操作系统执行上传命令：
     - **macOS / Linux**：
       ```bash
       curl -fsS -X PUT -H "Content-Type: <content_type>" --data-binary @"<local_path>" "<put_url>"
       ```
     - **Windows PowerShell**：
       ```powershell
       curl.exe -fsS -X PUT -H "Content-Type: <content_type>" --data-binary "@<local_path>" "<put_url>"
       ```
   - 将返回的 `public_url` 传入生成工具（`urls` / `image_url` / `last_frame_url` / `video_urls` / `audio_url`）。
2. **无本地终端权限降级**：若当前客户端没有本地命令执行能力（或用户拒绝执行上传命令），跳过本地直传，请提示用户直接提供可公开访问的素材 URL，或在 VivaReel 网页画布中直接上传后再继续。

## 4. 异步提交与分段轮询（严禁盲目重发）
- 调用 `generate_image` / `generate_video` / `replace_character` / `generate_audio` 后，保存返回的 `task_id` 与 `idempotency_key`。
- 循环调用 `get_task(task_id=..., wait_seconds=20)` 直到 `status` 变为 `"completed"` 或 `"failed"`。
- **重要防重原则**：若遇到网络抖动或工具超时，绝对不要更换 `idempotency_key` 重新提交扣费请求；先用原 `task_id` 调用 `get_task`，若未拿到 `task_id` 再复用原 `idempotency_key` 重试。
- 若返回 `insufficient_points`（402），直接展示当前通用/定向积分余额并提醒用户充值，切勿自动重试。

## 5. 成片落盘与交付回复（支持跨平台与无终端降级）
- 任务 `completed` 并拿到 `result_url` 后：
  - **当客户端具备本地终端与工作区写入权限时**，按操作系统将成片下载到当前工作区 `./outputs/<output_filename>`：
    - **macOS / Linux**：
      ```bash
      mkdir -p ./outputs && curl -fsSL "<result_url>" -o "./outputs/<output_filename>"
      ```
    - **Windows PowerShell**：
      ```powershell
      New-Item -ItemType Directory -Force -Path ./outputs | Out-Null; curl.exe -fsSL "<result_url>" -o "./outputs/<output_filename>"
      ```
  - **无本地终端权限降级**：若当前客户端没有本地命令执行或工作区写文件能力（或用户拒绝执行下载命令），跳过本地落盘，直接在回复中交付成片直链 `result_url`。
- 在最终回复中同时向用户说明：
  1. **本地文件路径**（已落盘时）或 **成片直链 `result_url`**（未落盘/无本地终端权限时）
  2. **积分消耗**（预估/实际扣减积分或免费体验标记）
  3. **VivaReel 画布直达链接**（`canvas_url`）与 **落画布状态**（`canvas_placement_status`；若用户浏览器正打开该画布，数秒内会自动增量显示新节点）
