---
name: test-drive-web-development
description: 在test-drive-web编写或审核Vue3、TypeScript页面、路由、身份及HTTP交互；用于本前端，不用于Java领域、SQL或后端权限实现。
---

# 前端开发

先读根AGENTS、前端Spec和API消费契约，沿页面→http→后端响应确认真实调用链。

- 优先复用http.ts、auth.ts、types/api.ts及现有页面模式；不用跨仓相对引用，不为小改动增加状态框架或通用表单引擎。
- Cookie/CSRF通过同源代理；注册不能设置管理员角色。前端守卫不代替服务端权限，预约状态/名额以响应为准。
- 创建未知结果保留UUID；参数改变才换号。草稿按当前账户隔离，退出/换账户清理，联系人不进入URL或日志。
- async页面处理加载/空态/失败/忙碌，筛选避免迟到响应覆盖。业务时刻统一Shanghai展示、UTC传输，不用前端时间绕过规则。
- 状态字段、接口字段和方法写简短业务注释，条件/循环带大括号，保持两空格格式与类型；不要逐行翻译代码或造无用抽象。

改契约时同步后端与本仓Spec；运行相关类型/构建/页面验证，随后按根AGENTS完成最终文件review。
