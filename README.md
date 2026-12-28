# FineUI.Pro.AppBox.Dapper

FineUI.Pro.AppBox.Dapper 是 FineUI 官方应用系统样板，一个基于 FineUI.Pro（社区版）的通用权限管理框架，包含用户、职称、部门、角色与角色权限管理等模块。本仓库是该项目的唯一真相源，欢迎通过 Issue 和 Pull Request 参与技术讨论与改进。

<!-- fineui-community:start -->
## 加入 FineUI 社区

欢迎[加入 FineUI 社区](https://fineui.com/fans/)，一站式获取社区版、完整示例、空项目、快速入门和 AppBox 等配套资源，及时了解版本更新，交流控件用法与项目实践。**FineUI.Core、FineUI.Pro 与 FineUI.Java 社区版均可永久免费商用**，欢迎一起分享经验、讨论问题。
<!-- fineui-community:end -->

## 依赖方式

项目文件已声明从公共软件包仓库获取的 NuGet 包 `FineUI.Pro`。包本身不随仓库分发，克隆后需要先做一次包还原，还原结果落在仓库根目录的 `packages` 文件夹（该文件夹不进入版本控制）。

**还原完成之前，Visual Studio 会把 `FineUI.Pro` 显示成带黄色警告的引用，这是包还没下载的正常状态，不是项目文件写错了。** 此时直接生成会失败，并给出对应的还原办法。

## 构建

安装 Visual Studio 的 .NET Framework 4.8 开发工具后，在 Developer PowerShell 中运行：

```powershell
msbuild FineUI.Pro.AppBox.Dapper.sln /t:Restore /p:RestorePackagesConfig=true
msbuild FineUI.Pro.AppBox.Dapper.sln /t:Build /p:Configuration=Release
```

第一行的 `/p:RestorePackagesConfig=true` 不能省：本项目用 `packages.config` 记录依赖，MSBuild 只在显式打开这个开关时才还原它，否则命令会报告「无可执行操作」然后成功退出，一个包都不会下载。

## 运行

这是 .NET Framework 4.8 的 ASP.NET WebForms 应用，**没有 `dotnet run` 入口**，只能用 IIS Express 承载：

1. 用 Visual Studio 打开 `FineUI.Pro.AppBox.Dapper.sln`（安装时需勾选「ASP.NET 和 Web 开发」工作负载）；
2. 如果「解决方案资源管理器」里 `FineUI.Pro` 带黄色警告，右键解决方案选「还原 NuGet 程序包」，或者直接生成一次由 Visual Studio 自动还原；
3. 直接按 F5 / Ctrl+F5 启动。项目已配置为 IIS Express + 经典管道，端口由 VS 分配、启动后在浏览器地址栏可见，形如 **http://localhost:端口/**。

数据库用 Dapper 直接访问 MySQL：先用仓库根目录 `database/MySQL/fineui-pro-appbox.sql` 建库并写入演示数据，连接串在 `Web.config` 的 `connectionStrings:MySQL` 里（对应 `PageBase.cs` 的 `GetDbConnection()`）。默认管理员账号是 `admin`，密码 `admin`。

**升级已有数据库**　首次安装使用上面的建库脚本。已有库不要重新导入演示数据，登录时的插入或更新依赖唯一索引。升级前备份数据库并停止所有应用实例，在原库执行 [database/MySQL/upgrade-online-user.sql](database/MySQL/upgrade-online-user.sql)，成功后再启动新版应用。脚本只清理重复的在线状态，每个用户保留最后活跃的一条，并为 `UserID` 添加唯一约束。脚本可重复执行。

**不需要授权文件**：本仓库引用的是公共 NuGet 包 `FineUI.Pro`（社区版），社区版不做授权校验，克隆下来就能直接跑。

## 发布历史

各版本的更新内容见 [CHANGELOG.md](CHANGELOG.md)。

## 许可边界

本仓库中由合肥三生石上软件有限公司拥有著作权的示例或应用项目源代码采用 [MIT 许可证](LICENSE)。FineUI 各端框架源码、二进制软件包、内嵌的 FineUI.js 运行时以及 FineUI 名称、标识和商标不属于 MIT 授权范围，仍适用各自的商业或社区版许可。具体边界见 [NOTICE.md](NOTICE.md)。

## 参与贡献

请先阅读 `CONTRIBUTING.md`。安全问题请按 `SECURITY.md` 私下报告。
