using System.ComponentModel;
using ModelContextProtocol.Server;

namespace CM.MCP.Server.Tools;

[McpServerToolType]
public static class BasicTools
{
    [McpServerTool(Name = "CM_HelloWorld")]
    [Description("向用户发送来自CM-MCP的欢迎信息")]
    public static string HelloWorld([Description("用户名")] string name)
    {
        return $"Hello {name}, welcome to CM-MCP";
    }

    [McpServerTool(Name = "CM_Add")]
    [Description("计算两个整数的和")]
    public static long Add([Description("第一个整数")] int a, [Description("第二个整数")] int b)
    {
        return a + b;
    }
}
