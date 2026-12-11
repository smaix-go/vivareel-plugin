# VivaReel Canvas and Points

[简体中文](../../../../skills/vivareel-canvas/SKILL.md) · English

Reply in the language the user requests. Otherwise, use the language of the current request. Follow any separate language requirements for generated content.

## Canvas and account operations

- Use `get_points_balance()` for the points balance. Search canvases with `list_canvas_projects(keyword=...)` and read details with `get_canvas_project(project_id=...)`. Use `create_canvas_project(name=..., description=...)` when the user asks to create a canvas.
- For a status check, call `get_task(task_id=..., wait_seconds=0, place_on_canvas=false)`. If the user wants to wait and only see the result, poll in intervals and keep `place_on_canvas=false`.
- Resolve `team_id` from the user's request or project context and carry it through search, details, creation, generation, and polling. If a team name cannot be resolved, ask for the team ID or have the user pick a canvas.

## 1. Validate the model and inputs

- Call `list_models(kind=...)` for a first-time generation or when model availability is uncertain. Choose a model with `is_available == true` that supports the required capability. For an unavailable model, explain the reason using the returned availability information or `min_tier` and suggest a suitable available model. An empty audio list means no audio models are available in the current account or environment.
- For images, choose `text_to_image` or `image_to_image` based on the presence of a reference image. For video, choose `text_to_video`, `first_frame`, `flf2v`, or `image_reference` based on the intended role of the inputs. For character replacement, choose `character_replace` and verify that you have one source video and one face reference image. For audio, use the input mode the model supports.
- **Before uploading**, check the model's duration range, resolutions, and reference limits for the selected capability. For reference-based video, also check which media types are supported. When a limit is absent, use the capability or tool documentation to resolve it. If the requirements cannot be met, explain the mismatch and suggest a model that supports them or ask which parameter can change.

## 2. Resolve the destination canvas

- Use an explicit `project_id` when provided. For a named canvas, call `list_canvas_projects(keyword=..., team_id=...)` in the appropriate personal or team scope. Reuse an unambiguous name match. If multiple canvases match, ask the user to choose. If none matches, use `project_name` to specify a new canvas in the same team scope.
- For the default canvas, omit `project_id` and `project_name`. Include `team_id` if a team was specified.
- Follow the service's default placement behavior. If the user only wants a local file or result link, pass `place_on_canvas=false` at submission and during polling.
- Once the model and canvas are resolved, use `get_points_balance()` and `estimate_points(...)` as needed. Share an available estimate before submission. Include `project_id` in the estimate when known.

## 3. Upload local references

For local image, video, or audio references, request `put_url` and `public_url` with `create_upload_url(filename=..., content_type=..., media_kind=...)` when the client can run terminal commands. Upload on the current platform.

**macOS or Linux**

```bash
curl -fsS -X PUT -H "Content-Type: <content_type>" --data-binary @"<local_path>" "<put_url>"
```

**Windows PowerShell**

```powershell
curl.exe -fsS -X PUT -H "Content-Type: <content_type>" --data-binary "@<local_path>" "<put_url>"
```

Use `public_url` after the PUT succeeds. Accessible URLs supplied by the user can be passed directly. If terminal access is unavailable or the user declines the upload, ask for an accessible URL or a link from a media upload made in the web canvas.

| Tool | Reference fields |
| --- | --- |
| `generate_image` | Put reference images in `urls`. |
| `generate_video` | Use `image_url` for the first frame and `last_frame_url` for the last frame. Put reference images, videos, and audio in `urls`, `reference_video_urls`, and `reference_audio_urls`, respectively. |
| `replace_character` | Put one face reference image in `urls` and one source video in `video_urls`. |
| `generate_audio` | Use `audio_url` for an audio reference or `image_url` for an image reference, depending on the model's capability. |

## 4. Submit and recover a task

- **Before the first paid call**, generate a unique `idempotency_key`, such as a UUID, and record it with the tool and request arguments in the conversation. Pass the key explicitly to `generate_image`, `generate_video`, `replace_character`, or `generate_audio`. Save the `task_id` when it returns.
- With a `task_id`, poll `get_task(task_id=..., wait_seconds=20)` in intervals. Carry forward the established `team_id` and `place_on_canvas` settings. If polling fails, resume checking the same task. Deliver the result on `completed`. On `failed` or another terminal status identified by the service, report the status and reason provided by the service.
- If submission times out before a `task_id` returns, retry only with the original tool, arguments, and `idempotency_key`. If the key or original arguments cannot be recovered, report the uncertain submission and pause resubmission. Use a new key for a separate generation request.
- On `insufficient_points` (402), report the available general and earmarked points balances and stop automatic retries.

## 5. Deliver the result

When the task is `completed` and returns `result_url`, download to `./outputs/<output_filename>` if the client can run commands and write to the workspace.

**macOS or Linux**

```bash
mkdir -p ./outputs && curl -fsSL "<result_url>" -o "./outputs/<output_filename>"
```

**Windows PowerShell**

```powershell
New-Item -ItemType Directory -Force -Path ./outputs | Out-Null; curl.exe -fsSL "<result_url>" -o "./outputs/<output_filename>"
```

If local access is unavailable, the user only wants a link, or the download fails, return `result_url`. In your final reply, report the local path or result link, the estimated or actual points cost or free trial status, and the returned `canvas_url` and `canvas_placement_status` when available.
