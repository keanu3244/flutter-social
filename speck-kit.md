🔧 指定 CLI 参考
该specify命令支持以下选项：

命令
命令	描述
init	从最新模板初始化一个新的指定项目
check	检查已安装的工具（git，，，/ ，，，，，，）claude​geminicodecode-insiderscursor-agentwindsurfqwenopencodecodex
specify init论点与选项
论点/选项	类型	描述
<project-name>	争论	新项目目录的名称（如果使用 `.` 则为可选--here，或者使用.`.` 作为当前目录的名称）
--ai	选项	可用的AI助手：claude，，，，，，，，，，，，，，，或​​​​​​​geminicopilotcursor-agentqwenopencodecodexwindsurfkilocodeauggieroocodebuddyampq
--script	选项	可使用的脚本版本：sh（bash/zsh）或ps（PowerShell）
--ignore-agent-tools	旗帜	跳过对 Claude Code 等 AI 代理工具的检查
--no-git	旗帜	跳过 Git 仓库初始化
--here	旗帜	在当前目录中初始化项目，而不是创建新项目。
--force	旗帜	在当前目录初始化时强制合并/覆盖（跳过确认）
--skip-tls	旗帜	跳过 SSL/TLS 验证（不建议）
--debug	旗帜	启用详细调试输出以进行故障排除
--github-token	选项	用于 API 请求的 GitHub 令牌（或设置 GH_TOKEN/GITHUB_TOKEN 环境变量）
示例
# Basic project initialization
specify init my-project

# Initialize with specific AI assistant
specify init my-project --ai claude

# Initialize with Cursor support
specify init my-project --ai cursor-agent

# Initialize with Windsurf support
specify init my-project --ai windsurf

# Initialize with Amp support
specify init my-project --ai amp

# Initialize with PowerShell scripts (Windows/cross-platform)
specify init my-project --ai copilot --script ps

# Initialize in current directory
specify init . --ai copilot
# or use the --here flag
specify init --here --ai copilot

# Force merge into current (non-empty) directory without confirmation
specify init . --force --ai copilot
# or 
specify init --here --force --ai copilot

# Skip git initialization
specify init my-project --ai gemini --no-git

# Enable debug output for troubleshooting
specify init my-project --ai claude --debug

# Use GitHub token for API requests (helpful for corporate environments)
specify init my-project --ai claude --github-token ghp_your_token_here

# Check system requirements
specify check
可用的斜杠命令
运行后specify init，您的 AI 编码代理将可以使用以下斜杠命令进行结构化开发：

核心指令
规范驱动开发工作流程中必不可少的命令：

命令	描述
/speckit.constitution	制定或更新项目管理原则和开发指南
/speckit.specify	明确你想构建什么（需求和用户故事）
/speckit.plan	使用您选择的技术栈创建技术实施计划。
/speckit.tasks	生成可执行的任务清单以供实施
/speckit.implement	按照计划执行所有任务以构建该功能。
可选命令
用于提高质量和验证的附加命令：

命令	描述
/speckit.clarify	澄清未明确说明的领域（建议之前/speckit.plan；以前/quizme）
/speckit.analyze	跨工件一致性和覆盖率分析（运行于之后/speckit.tasks，运行于之前/speckit.implement）
/speckit.checklist	生成自定义质量检查清单，以验证需求的完整性、清晰度和一致性（例如“英语单元测试”）。