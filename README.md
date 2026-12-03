# Test Drive · 前端

Vue3 + TypeScript + Vite + Element Plus的客户预约与门店工作台。后端独立在[test-drive-system](https://github.com/IDAlreadyRegistered/test-drive-system)，本仓库不包含Java、数据库或后端构建。

修改前读[AGENTS.md](AGENTS.md)；本仓库独立维护[Spec](specs/001-test-drive/spec.md)、[计划](specs/001-test-drive/plan.md)、[任务](specs/001-test-drive/tasks.md)及[skills](docs/skills.md)。页面结构见[架构](docs/architecture.md)，消费协议见[API](docs/api.md)。

## 运行与构建

需要Node20.19+或22.12+及npm，版本由package-lock.json锁定。先按后端README启动127.0.0.1:8080服务，再从本仓库根目录执行：

```powershell
npm ci
npm run dev
```

访问http://127.0.0.1:5173/，管理区为/admin；Vite将同源/api代理到后端，不在浏览器存储Token。演示账户/密码由后端本地配置提供，本仓库不保存密码。

```powershell
npm run build
./scripts/Verify.ps1
./scripts/Package-Source.ps1
```

build包含vue-tsc类型检查和Vite生产构建。Verify执行锁文件安装、build及差异检查；Windows默认Node过旧时，可传`-NodeExecutable`和`-NpmCli`（npm-cli.js路径）。没有安装自动化单测/E2E框架，构建通过不等于页面行为或单测通过，实际验证见[记录](docs/verification.md)。

源码包输出`.artifacts/test-drive-web-source.zip`，包含本前端源码、锁文件、AGENTS、skills、spec及文档，排除node_modules、dist、凭据和Git数据。

## 页面与边界

客户：登录/注册、城市门店、车型/日期/时段、预约提交、个人列表/详情/取消。门店：概览、预约列表/详情及确认/拒绝/完成/未到店、资料/车型/时段/容量管理。

状态与名额以服务端为准。请求失败保留表单和同一创建UUID，会话失效后可登录恢复同账户草稿；主动退出/切换账户清理旧内容。角色守卫只改善体验，不能代替后端授权。手机号未验证，驾照线下核验，真实短信和VIN排班不在P0。

```text
src/                      页面、布局、路由、类型化API与身份composable
docs/                     前端架构、消费契约、技能及验证
.agents/skills/           Vue开发、前端测试与OCR审核技能
specs/001-test-drive/     前端Spec、计划与任务
scripts/                  独立验证与源码打包
```

部署时由同源HTTPS反向代理托管dist，历史路由回退index.html，/api转发后端；Vite preview仅是本地预览，不替代生产代理。前端不直接连接MySQL，也不调用Java领域类。
