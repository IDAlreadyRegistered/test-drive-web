# 前端实施计划

1. 按页面→路由/身份→HTTP契约确认当前行为，复用现有组件和composable。
2. 维护客户浏览/预约与门店处理/资源两套布局，失败与会话恢复是正常流程的一部分。
3. 从根package.json独立安装、类型检查与构建；不调用Maven或假定相邻后端源码目录。
4. 启动独立后端服务后验证实际Cookie/CSRF、资源选择、预约与管理动作，检查状态同步、失败反馈与身份恢复。
5. 按本仓AGENTS使用OCR delegate逐文件review，独立commit/push及生成前端源码包。

[Spec](spec.md) · [任务](tasks.md) · [验证](../../docs/verification.md)
