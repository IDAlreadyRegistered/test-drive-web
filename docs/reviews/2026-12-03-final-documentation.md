# 最终规范文档审核

采用open-code-review-delegate；OCR解析变更文件与规则，当前模型逐文件核对，补充覆盖默认排除的Markdown。

范围：AGENTS、前端验证技能、技能索引及Spec计划/验收清单。规范只描述最终规则、交付项与验收条件；保留Cookie/CSRF、UUID、草稿隔离、注释与每次提交review要求。任务与FE-S场景保持对应，不把构建或后端测试当成前端自动化测试。

验证：变更文档本地引用、技能元数据与quick_validate、git diff --check通过。仅修改文档，未重新执行应用测试；OCR原技能与LICENSE没有修改。

total_files=6，reviewed_files=6，skipped_files=0，coverage_rate=100%。无未解决的阻断问题。
