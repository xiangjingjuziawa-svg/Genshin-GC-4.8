# Grasscutter 4.8.0 CN — 完整版（含源码）

适配《原神》4.8.0 国服客户端（CNRELWin4.8.0）的自建私服。

## 下载

| 文件 | 说明 |
|---|---|
| `GC48-server.zip` | 服务端：jar + 配置 + 启动脚本 + 客户端补丁 + 配置说明 |
| `GC48-source.zip` | 完整源码（Grasscutter 1.7.4 + 4.8 移植改动） |
| `GC48-deps.zip` | 4.8 协议/KCP/jctools/自定义握手依赖 jar |
| `resources-4.8.0.zip` | 游戏资源（41069 文件，1.28 GB） |

## 安装

```
1. 解压 GC48-server.zip → 得到 jar + config.json + 启动脚本
2. 解压 resources-4.8.0.zip → resources 文件夹放服务端目录
3. 装 JDK 17 + MongoDB（127.0.0.1:27017）
4. 双击 启动服务端_原版.cmd
5. 客户端：Astrolabe.dll 覆盖到 <客户端>\YuanShen_Data\Plugins\
   客户端目录必须纯英文路径（如 H:\YuanShen_4.8.0）
```

## 关键配置（必看）

```json
"useXorEncryption": true,      // 必须 true
"useUniquePacketKey": false,   // 必须 false ← 否则 token 后两端密钥不一致
"logPackets": "NONE"           // 安静日志；排查改 ALL
```

## 源码改动（相对 Grasscutter 1.7.4）

| 文件 | 改动 |
|---|---|
| `GameConstants.java` | VERSION → 4.8.0 |
| `GameServerPacketHandler.java` | 用 Protocol48 映射 opcode + SceneHandshake48 握手分发 |
| `GameSession.java` | 增加 sceneHandshake48 字段/获取器 |
| `PacketOpcodesUtils.java` | 从 proto48/runtime.json 构建 opcode→名字反查表 |
| `build.gradle` | 依赖 gc48proto/kcp/jctools/proto48 四个 jar |

另外在 jar 层做了两处加固（源码同步保留）：
- `GameSession.handleReceive`：魔数错位自动重新对齐，不再整帧丢弃
- `logback.xml`：`%highlight(%level)` 彩色（INFO 蓝 / WARN ERROR 红）
- `languages/*.json`：清除 ANSI 转义（修复控制台漏色）

## 已验证

- 登录 → 场景 READY/INIT/DONE → 进世界 ✅
- 日志显示 4.8 真实包名（EnterSceneReadyReq 等）✅
- 掉包自动重新对齐 ✅

## 许可

基于 [Grasscutter](https://github.com/Grasscutters/Grasscutter)（AGPL-3.0）与 KeiLuna 2.0.3 定制分支。
游戏资源版权归 miHoYo 所有，仅供学习研究。

## 联系

QQ 3663976282 ｜ xiangjingjuziawa@gmail.com
---

## 源码快照（2026-12-12）

Release **v1.3.0** 附带完整源码与修复文档：

- GC48-LunaGC-src-1212.zip — LunaGC_4.8.0 源码 + 我们在用的全部修改
- 今日修复清单_1212.md — 当天修的问题清单
- 密码校验说明.md — 客户端 RSA 公钥替换原理（换客户端必须重做）

下载：https://github.com/xiangjingjuziawa-svg/Genshin-GC-4.8/releases/tag/v1.3.0