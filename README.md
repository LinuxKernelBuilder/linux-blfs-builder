# linux-blfs-builder

按 BLFS 12.4 的 libuv 配方，从固定源码版本编译并暂存共享库和开发文件。

运行 `./run.sh /tmp/libuv-stage`。配方依据 [BLFS libuv](https://www.linuxfromscratch.org/blfs/view/12.4/general/libuv.html)，源码取 libuv 官方 v1.51.0 tag 归档。CI 链接并执行真实 libuv 定时器。可在准备好开发依赖的 LFS 中运行。

## 验证

使用 Ubuntu 24.04。运行 `./test.sh` 执行与 PR 相同的验收。查看 Actions 工件 evidence 获取本次日志、摘要或原始测量结果。

项目原创脚本采用 MIT 许可证。外部软件及被处理的文件保留其上游许可证。

在尚未安装 curl 的 LFS 用户空间内可指定 LIBUV_ARCHIVE=/path/to/v1.51.0.tar.gz 使用预取源码。在线、离线入口执行相同的 SHA-256 核验。
