# CM-MCP

CM-MCP 计划通过模型上下文协议（MCP）让 AI 客户端调用 Unity 编辑器工具。

当前仓库包含一个面向 .NET 10 的 C# 控制台项目。第一阶段将通过标准输入输出（STDIO）提供 `hello_world` 和 `add` 两个工具，后续再接入 Unity。

## 本地运行

安装 .NET 10 SDK 后，可用支持 .NET 10 的 Visual Studio 打开根目录的 [CM-MCP.slnx](CM-MCP.slnx)，或在仓库根目录执行以下命令。

```powershell
dotnet build CM-MCP.slnx
dotnet run --project Server/CM.MCP.Server --no-build
```

当前程序输出 `Hello, World!` 后退出。MCP 工具尚未实现。

## 项目结构

- [CM-MCP.slnx](CM-MCP.slnx) 管理仓库中的 .NET 项目。
- [Server/CM.MCP.Server](Server/CM.MCP.Server/) 包含服务端项目和程序入口。
