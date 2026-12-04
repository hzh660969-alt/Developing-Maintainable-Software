# 提交前必须由你完成

代码、测试、README、Design.pdf 和 Javadoc 已准备。当前包不是可以不检查就直接提交的最终版。

1. 在 Project 文件夹执行 `mvnw.cmd clean verify`，再运行 `run.cmd`。正常构建是 37 项通过、1 项桌面测试跳过；`mvnw.cmd -Dsnake.uiTest=true test` 应是 38 项通过。
2. 创建你自己的 GitHub 空仓库，按 README 的命令推送，填写个人仓库 URL。原仓库地址不能代替个人仓库地址。私有仓库要邀请 kooitt。
3. 按 `DEMO_SCRIPT.md` 录制不超过 3 分钟的 Demo.mp4，需要你本人声音，明确讲两项最满意的成果。将文件放到 COMP2042HeZhuohang 根目录。
4. 阅读 `QA_STUDY_NOTES.md`，能解释 Game.tick、输入缓冲、尾部碰撞、能力持续时间、工厂及存档流程。
5. 根据 `AI_USE_DECLARATION_DRAFT.md` 如实填写课程官方 AI 声明表。这里的实现和文档用了大量 AI 协助，不能描述成只用了润色。
6. 在另一台真实电脑上构建和运行。当前完成的是同一台电脑换目录验证，不等价于另一台电脑验证。
7. 代码实际在 Codex 中编辑，用 JDK 25 构建，所以内部项目压缩包名为 `HeZhuohang_Codex_25.zip`。如果你后续在 IntelliJ/Eclipse 中完成开发，应按真实情况更新名称和 README。
8. 你做了后续修改时，重新跑测试、生成 Javadoc，更新设计图和 README，再重新压缩内部项目。最后把 COMP2042HeZhuohang 整个文件夹打成一个小于 250MB 的 zip 上传 Moodle。

不要虚构 Git 历史、另一个电脑的测试、自己的配音或对代码的理解。保留真实的修改和学习记录。
