# 前端架构

本仓库独立构建Vue客户端，服务端在[test-drive-system](https://github.com/IDAlreadyRegistered/test-drive-system)。前后端只通过HTTP契约协作，不使用跨仓相对路径、Git子模块或共享node_modules。

## 结构与调用

```text
views -> api/http.ts -> 同源/api/v1 -> 后端
router -> composables/auth.ts -> 当前身份
types/api.ts -> 响应类型、状态展示及Shanghai日期格式
```

- layouts包含客户/管理导航；views/customer包含登录、门店、预约列表与详情；views/admin包含概览与资源管理。列表/详情按props复用展示，不作为授权边界。
- router懒加载页面，守卫负责登录引导和角色分区；后端逐请求核对真实账户/门店。
- http.ts统一Cookie、CSRF、form登录、JSON、15秒超时与ApiError；写请求不自动重试，失败附requestId。
- auth.ts用轻量composable管理身份，没有引入全局状态框架。公开资源和预约结果以实际API为准，不用静态假数据填成功状态。

## 一致性与恢复

预约提交使用UUID绑定规范化参数，响应未知保留原号；参数变化后换新号。当前标签页sessionStorage草稿按账户ID绑定，退出/换账户清理；登录回跳URL只包含资源选择，不含联系信息。私有页会话失效跳登录并卸载旧预约快照。

可约提示来自服务端；浏览器只负责Shanghai日期输入和UTC转换。确认/完成/未到店按钮提交后仍由后端时间与状态守卫裁定，失败刷新真实状态。资源列表的开放/容量修改不会在前端偷偷改变已有预约。

## 构建与联调

package.json与package-lock.json位于根目录；npm ci和npm run build不要求后端源码存在。运行页面业务需独立后端服务，Vite将/api代理到127.0.0.1:8080。部署时静态dist与API同源反向代理，不能直接用vite preview当生产服务。

API消费快照见[契约](api.md)，以后端client DTO与其API文档为准；变更跨两仓同步。没有真实短信/VIN功能，也没有自动化测试框架；类型检查、构建和浏览器执行范围必须分别报告。
