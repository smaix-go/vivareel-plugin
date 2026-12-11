---
description: 查看 VivaReel 积分余额、画布项目列表、生成历史或新建画布项目
---

请加载 `vivareel-canvas` 技能，根据用户需求执行画布与账户查询或管理操作：
- 查询积分余额：调用 `get_points_balance()`
- 列出画布项目：调用 `list_canvas_projects(keyword=..., team_id=...)`
- 查看画布详情与最近生成记录：调用 `get_canvas_project(project_id=...)`
- 创建新画布项目：调用 `create_canvas_project(name=..., description=...)`
- 查询特定任务状态：调用 `get_task(task_id=..., wait_seconds=0..25)`

用户需求：$ARGUMENTS
