# 前端独立仓库审核

基线为旧工程frontend子目录过滤历史dff1e22；本仓使用open-code-review-delegate，OCR解析文件/规则，由当前模型审核所有本轮新增的规范、配置、脚本、文档和Spec，默认排除文件补充覆盖。

原src、入口、锁文件、package.json、tsconfig、Vite配置与提取历史逐项一致；新历史不包含后端源码。本轮新增独立AGENTS、Vue开发/测试技能、OCR技能及许可证、消费契约与页面Spec，未修改预约/会话业务代码或引入运行时依赖。

复核技能职责与来源、Cookie/CSRF和UUID恢复约束、API权威来源、根目录脚本及源码包边界。npm ci/vue-tsc/Vite构建通过；与独立后端实际完成门店查询、CSRF登录、个人预约列表和退出。没有把构建或后端测试冒称前端单测/E2E。

链接、JSON/YAML、技能元数据、原OCR快照/许可证与凭据排除检查通过；源码包按最终清单检查。通用技能校验器对原OCR compatibility字段的限制如实记入验证记录，不改写原快照。没有未解决阻断问题。

覆盖：total_files=23，reviewed_files=23，skipped_files=0，coverage_rate=100%。逐文件规则与散列保存在本机忽略目录.artifacts/split-review。本仓独立提交和推送，不依赖后端源码相对路径。
