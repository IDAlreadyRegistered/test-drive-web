# 前端协作规则

适用于本test-drive-web仓库。后端在[test-drive-system](https://github.com/IDAlreadyRegistered/test-drive-system)，本仓库有独立AGENTS、skills、Spec和Git提交，不依赖相邻工作目录。

## 开始与范围

先读[前端Spec](specs/001-test-drive/spec.md)、[架构](docs/architecture.md)、[API消费契约](docs/api.md)及当前差异。Vue3/TypeScript/Vite/Element Plus版本锁定，不为普通页面增加状态框架、通用引擎或Java/MySQL代码。

## 实现约束

- API/CSRF/超时/错误复用src/api/http.ts；身份复用composables/auth.ts，状态展示复用types/api.ts。
- Cookie同源会话，不存Token/密码，不信任前端role/dealerId作为服务端授权。具体权限、容量、时间和状态转换由后端决定。
- 每次创建意图一个UUID；未知结果重试保留原号，参数变更再换号。不自动重放写操作。联系人不放URL。
- 同账户草稿只存当前标签页必要内容；切换账户或主动退出清理，私有页401卸载旧数据并保留登录回跳。
- 页面有加载、空态、失败、忙碌反馈；异步筛选避免旧响应覆盖新结果。手机号列表脱敏来自后端，授权详情才能显示完整号码。
- Shanghai日期只作选择/展示，不用浏览器时间绕过服务端规则。时间输入转UTC，请勿提供修改服务器时间的页面后门。
- 两空格、UTF-8、简短函数/状态字段/接口字段注释，条件和循环带大括号。保持简单可读，不为可扩展性预建无用抽象。
- 改HTTP字段/错误语义时与后端同步契约与Spec；不自行修补一套相近的业务规则。

## 技能与每轮审核

- Vue/TypeScript/API/页面开发使用[web开发技能](.agents/skills/test-drive-web-development/SKILL.md)。
- 测试范围判断和验证使用[web测试技能](.agents/skills/test-drive-web-testing/SKILL.md)。目前typecheck/build与人工浏览器验证，不能宣称已有自动化单测/E2E套件。
- 每次文件交付、commit、PR更新前必须使用[OCR delegate](.agents/skills/open-code-review-delegate/SKILL.md)：OCR解析文件/规则，当前模型逐文件审核代码、配置、测试与文档。默认排除文件补充规则并审核，记录reviewed/skipped/覆盖率及发现。
- [OCR独立管线](.agents/skills/open-code-review/SKILL.md)仅在用户选择且provider已配置时使用，不为例行review要求新密钥。
- 修复后复验最终文件；未解决Critical/High或影响权限/正确性的Medium不能标可提交。review不额外授予commit/push/发信权限，按当前用户授权执行。

## 验证与交付

AGENTS.md、项目skills与Spec（含plan/tasks）只描述最终规则、目标设计、交付项和验收条件，不记录修改经过、提交历史、执行状态或测试次数。实际测试与审核结果分别写docs/verification.md和docs/reviews/。

按实际修改执行npm run build、相关浏览器流程及git diff --check；纯文档只查链接/事实/格式。测试与联调结果写docs/verification.md，未执行项如实列出。打包排除凭据、运行数据、node_modules、dist和.git。不得复制用户个人记忆为项目skill，不改全局技能。
