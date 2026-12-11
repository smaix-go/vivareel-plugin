---
name: vivareel-canvas
description: >-
  使用 VivaReel 站内积分在远程画布中进行 AI 生图、生视频、视频换人与生音频创作，并自动落盘到本地工作区与 VivaReel 画布节点。
  Generate images, video, character replacements, or audio with VivaReel points. Manage canvas projects and deliver media to the canvas or workspace.
---

# VivaReel 画布与积分

简体中文 · [English](../../docs/en/skills/vivareel-canvas/guide.md)

回复使用用户明确指定的语言。没有指定时，使用当前请求的语言。生成内容的语言按用户单独指定的要求执行。

## 画布与账户操作

- 查询积分使用 `get_points_balance()`。搜索和查看画布分别使用 `list_canvas_projects(keyword=...)` 和 `get_canvas_project(project_id=...)`。用户明确要求新建时调用 `create_canvas_project(name=..., description=...)`。
- 用户只想查询任务状态时，调用 `get_task(task_id=..., wait_seconds=0, place_on_canvas=false)`。用户要求等任务结束但只查看结果时，可以分段等待，保持 `place_on_canvas=false`。
- 用户指定团队时，从请求或已有项目上下文确定 `team_id`，并在画布搜索、详情、新建、生成和任务查询中沿用。只知道团队名称且无法解析时，请用户补充团队 ID 或选定画布。

## 1. 生成前校验模型与素材

- 首次生成或不确定模型时，调用 `list_models(kind=...)`。只选择 `is_available == true` 且支持所需能力的模型。模型不可用时，依据返回的 `min_tier` 或可用性信息说明原因，并给出支持当前需求的可用模型。音频列表为空时，说明当前账号或环境没有可选的音频模型。
- 生图按是否带参考图选择 `text_to_image` 或 `image_to_image`。生视频按素材选择 `text_to_video`、`first_frame`、`flf2v` 或 `image_reference`。换人选择 `character_replace` 并核对一个源视频和一张参考人脸图。音频依照模型实际支持的输入方式选择。
- **上传前**检查模型对所选能力返回的时长范围、分辨率和各类参考素材数量上限。参考生视频还要核对模型实际支持图片、视频或音频中的哪些类型。字段缺省时依照能力详情或工具说明，避免猜测上限。用户指定的条件无法满足时，说明冲突并给出支持该条件的模型，或请用户确认要调整的参数。

## 2. 确定生成任务的画布

- 优先使用用户指定的 `project_id`。用户仅给出名称时，在相应个人或团队范围调用 `list_canvas_projects(keyword=..., team_id=...)`，只复用名称明确匹配的项目。同名项目有多个时，请用户选定。未找到指定名称时，沿用同一 `team_id`，可通过 `project_name` 指定新画布。
- 未指定画布时，省略 `project_id` 和 `project_name`，使用服务端的默认画布。若用户指定了团队，仍然传 `team_id`。
- 生成通常沿用服务端的落画布默认行为。用户明确只要本地文件或直链时，生成和后续轮询均传 `place_on_canvas=false`。
- 确定模型和画布后，按需用 `get_points_balance()` 和 `estimate_points(...)` 检查积分，并在提交前告知可取得的预估费用。已知 `project_id` 时，在估算中沿用该项目。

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
   - 仅在 PUT 成功后使用对应的 `public_url`。用户提供的可访问素材 URL 可以直接使用。
2. **无本地终端权限降级**：若当前客户端没有本地命令执行能力（或用户拒绝执行上传命令），请用户提供可公开访问的素材 URL，或在 VivaReel 网页画布上传并取得可用链接后再继续。

按工具和素材用途传入 URL：

| 工具 | 素材字段 |
| --- | --- |
| `generate_image` | 参考图放入 `urls`。 |
| `generate_video` | 首帧使用 `image_url`，尾帧使用 `last_frame_url`。作为参考素材的图片、视频、音频分别放入 `urls`、`reference_video_urls`、`reference_audio_urls`。 |
| `replace_character` | 一张参考人脸图放入 `urls`，一个源视频放入 `video_urls`。 |
| `generate_audio` | 根据模型能力，参考音频使用 `audio_url`，参考图使用 `image_url`。 |

## 4. 提交与恢复任务

- **首次付费调用前**生成唯一的 `idempotency_key`，例如 UUID，并在会话中记录对应的工具和请求参数。调用 `generate_image`、`generate_video`、`replace_character` 或 `generate_audio` 时显式传入该键，收到响应后保存 `task_id`。
- 已有 `task_id` 时，调用 `get_task(task_id=..., wait_seconds=20)` 分段等待，沿用已确定的 `team_id` 和 `place_on_canvas`。后续查询失败时继续查原任务。收到 `completed` 时交付结果。收到 `failed` 或服务明确标记的其他终态时，交代状态和服务返回的原因。
- 提交超时且没有 `task_id` 时，仅用原工具、原参数和原 `idempotency_key` 重试同一次请求。如果防重键或原参数无法恢复，报告提交结果待确认，暂缓再次提交。新的独立生成请求使用新键。
- 若返回 `insufficient_points`（402），展示能取得的通用、定向积分余额并说明积分不足，停止自动重试。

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
  - **无法本地落盘时**：若当前客户端缺少本地命令执行或写入权限、用户要求只返回链接或下载失败，在回复中交付成片直链 `result_url`。
- 在最终回复中同时向用户说明：
  1. **本地文件路径**（已落盘时）或 **成片直链 `result_url`**（未落盘/无本地终端权限时）
  2. **积分消耗**（预估/实际扣减积分或免费体验标记）
  3. **VivaReel 画布直达链接**（`canvas_url`）与实际返回的 **落画布状态**（`canvas_placement_status`）。
