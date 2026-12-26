# Dev Collaboration

一套面向多 Agent 开发的协作约定。它把工作模式、分支权限、身份声明、验证节奏和交付边界写成 Agent 可以直接执行的规则，避免不同工具各自猜测流程。

本仓库同时提供工具无关的 [GUIDE.md](GUIDE.md) 和 Codex Skill。Git 工作台可以通过 `git workbench collaborators`、`git workbench claim` 和 `git workbench commit` 与这些规则配合。

## 适用场景

- 协作异步：Agent 编写工具函数或 API，用户验证并提交，再编写主要逻辑。
- 协作同步：双方负责不同模块，Agent 在自己的分支上小步验证和提交。
- 验收模式：Agent 独立完成项目，用户负责验收、提交和合并。
- 多个 Agent 使用独立 worktree 并行完成不同的大模块。
- 外派任务：主工作区的 Agent 按用户给出的模块和 worktree，生成可直接发给另一个 Agent 的同步开发提示词。

## 安装 Codex Skill

Windows PowerShell：

```powershell
.\scripts\install.ps1
```

Linux 或 macOS：

```bash
./scripts/install.sh
```

脚本把 `skills/dev-collaboration` 安装到 Codex 的个人技能目录。使用 `-TargetRoot` 或 `CODEX_HOME` 可以指定其他位置。安装脚本只复制本仓库中的文件，不读取或写入项目仓库。

## 在项目中使用

在对话里明确说明工作模式和负责范围，然后要求 Agent 使用 `$dev-collaboration`。例如：

```text
使用 $dev-collaboration，按协作同步模式负责电机驱动模块。
所有改动放在你自己的任务分支，每完成一个可验证的小功能就提交一次。
```

身份信息由 Git 工作台保存。Agent 通过 `git workbench collaborators --json` 读取当前配置，不把姓名、邮箱或本机路径写进提示词。

## 仓库结构

```text
dev-collaboration/
  GUIDE.md                         工具无关的协作规则
  skills/dev-collaboration/        Codex Skill
  scripts/                        安装脚本
  CONTRIBUTING.md                  参与改进的约定
  SECURITY.md                      安全问题报告方式
```

## 核心原则

- 所有 Agent 改动都进入自己的任务分支，不直接修改主线。
- 工作模式由用户在对话中说明，程序不保存或猜测模式。
- 只有协作同步模式允许 Agent 在自己分支上提交和回退。
- 每完成并验证一个小功能再提交，不堆积未经验证的大批改动。
- 新项目或新模块先确认方案，再生成最小可编译骨架。
- 提示词不保存个人身份和本机路径。

## 参与贡献

欢迎提交问题和改进。开始前请阅读 [CONTRIBUTING.md](CONTRIBUTING.md)。涉及未公开漏洞时请按 [SECURITY.md](SECURITY.md) 私下报告。

## 许可证

[MIT](LICENSE)
