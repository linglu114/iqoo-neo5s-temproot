# iQOO Neo5S（PD2154）解锁 BL 实操方案 —— 9008 短接路线

> 机型：iQOO Neo5S / PD2154 / 骁龙 888（SM8350）/ 出厂 OriginOS Ocean
> 整理时间：2026-12-01　依据：ROM乐园、CSDN、viQOO 工具箱源码反解、leadroyal 实测、东海论坛、酷安帖

---

## 一、先做这一步：看版本号

设置 → 关于手机 → 版本号（形如 `PD2154_A_2.10.6`）。**这决定你要不要拆机。**

| 当前版本 | 结论 |
|---|---|
| ≤ 2.10.6（含） | **不用拆机、不用降级**，直接走第四节「fastboot 解锁」 |
| = 2.8.4 或 2.9.x | 最优状态，viQOO 工具箱作者实测过 Neo5S-2.8.4 |
| > 2.10.6（如 3.x / OriginOS 4） | 官方工具已不支持降级，只能售后降级或 9008 强刷（第二、三节） |

依据：
- ROM乐园教程原文：「高于 2022 年 5 月以后的系统，都可能解锁 BL 失败」，实测 Neo5S 要降到 **2.84** 版本（官方尚未修复漏洞的版本）。 http://47.56.223.177/lec/read?id=1022
- CSDN 教程原文：「当前版本号为 2.10.6 以内包括 2.10.6，不在的自己去售后降级，降级不了的后面教程不需要看了」。 https://blog.csdn.net/weixin_49941977/article/details/139986564
- viQOO 工具箱 `bin/credits/tester.txt` 内有测试员记录 **Neo5S-2.8.4**，即该工具在 Neo5S 2.8.4 上实测通过。

---

## 二、物料清单（9008 强刷才需要全部）

**软件**
1. **viQOO 工具箱**（核心，负责解锁）：本机已拉取完整仓库 `refs/viqoo/`，含 `bin/fastboot_vivo.exe`（改装版 fastboot，解锁指令就在里面）、`bin/vendor.7z`（内含 vendor.img 554MB）、`bin/vbmeta_empty.img`。源：https://gitee.com/studyis01/viqoo
2. **vivo USB 驱动**：http://pcstatic.vivo.com.cn/upload/usb_driver/vivo_usb_driver.exe
3. **PD2154 9008 线刷包**（含 firehose，2.8.4 或 2.10.6 版本）：见第五节「固件从哪来」
4. **AFTool 或同类 vivo 9008 烧录工具**（官方售后内部工具，需授权）

**硬件**
1. 螺丝刀（拆后盖）、塑料撬片、**金属镊子**（短接用）
2. 数据线（原装优先）+ Windows 电脑

---

## 三、路线 A：先试官方/售后降级（最省事，优先考虑）

### A1 官方自助降级工具 —— 大概率不支持 Neo5S
- 工具直链：https://assp.vivo.com/api/portal/download/downgrader_tool （1.1.1.exe，约 110MB）
- 教程（2025-11-04 修订）：https://bbs.vivo.com.cn/newbbs/thread/32215628
- **但现行「降级适用场景」只保留 OS4→OS5、OS5→OS6、OS6→OS7 这类相邻降级**，2021 年旧版教程里的「OS4 降 OS3、Android 14 降 13、13 降 12」已被删掉。Neo5S 是 2021-12 机型，插上后很可能直接报「当前手机不支持降级 / 暂无可降级的系统版本」。
- 试一次成本 10 分钟，值得先试。

### A2 售后降级（有实测案例）
- 酷安 46635840（@百布丁泷州，2023-06-05）：「iQOO Neo5s 客户去售后降级到 2.10.6 之前，直接解锁 BL 并 Root（Magisk 25.2）」
- 酷安 74806322（@時宜，2026-11-02）：官方自助「只能降到老版本的最后一个，非得去一趟售后才能选指定版本」。
- 去售后要明确说：**降到 2.8.4 或 2.10.6**，不要说「降级」了事（默认只会给你降相邻的那一档）。

---

## 四、路线 B：9008 短接强刷降级（你要走的路）

### B1 拆机短接进 9008
1. 关机，**不装电池**（避免短接时烧板）。
2. 拆后盖，找到主板测试点：Neo5S 的短接点在**电池座下方两个测试点**（抖音 @ 相关视频描述「电池座椅下方，两个点用镊子连起来」；东海论坛 tid=7227 有箭头标注图）。
3. 用金属镊子**同时短接这两个点，持续约 3 秒**，保持短接的同时插 USB 线连电脑。
4. 电脑设备管理器出现 **Qualcomm HS-USB QDLoader 9008**（端口 COMx）= 成功进入 EDL。
   - 没反应：换线、换 USB 口（优先主板后置 USB2.0）、确认驱动已装。
   - 东海论坛原文提醒：「短接后立即连接电脑」「刷机后首次开机等 15–20 分钟」。

### B2 用 9008 工具刷入 2.8.4 / 2.10.6
vivo 的 9008 不是高通公版 QFIL 就能刷——**firehose 带签名校验**。
- leadroyal 实测（vivo U1）：9008 下用公版工具 `program` 写分区会直接返回 `result is=0, Unauthorized tag`，因为 firehose 的 `parse_sig` 要校验 `emmcid=…&key=elk&op=qfil` 的 RSA 签名。 https://leadroyal.cn/p/2613/
- 酷安 72998908（@浮邱，2026-07-29）尝试 vivo Z5：「使用其 prog_firehose 所有包内的都试过失败，使用刷机匝只成功发送引导而无权读写，日志提示需要授权」。

所以现实做法只有两种：
1. **AFTool 免授权版 / 第三方烧录工具**：选「高通手机 → 9008 格式化升级 → 选资料目录 → 下载 → 关机按音量+/- 插线」。论坛提示「部分新型号引导加密，平台无法破解」，Neo5S 属于 2021 年机型，理论上在支持范围内但需实测。
2. **ROM乐园 / ROM基地 远程刷机（付费）**：他们掌握工具和包，酷安上也有多家服务商（如 75342727、75322935）做 vivo 全系降级。ROM乐园远程入口：http://www.romleyuan.com/lec/read?id=70

> 酷安另一条实测（74547313，@MitCarsonLin，2026-10-22）：「vivo 官方的 Aftool 似乎已经全部失效了」，最后换了第三方工具才成功进 9002 线刷。**说明 2026 年 AFTool 官方版基本不可用，必须找替代工具。**

---

## 五、固件从哪来

已确认存在这些版本号（公开固件库索引到 PD2154）：
- `PD2154_A_2.10.6`（约 4.64GB，QFIL/卡刷，LA.UM.9.14 R1-12600）
- `PD2154_A_2.9.6`、`PD2154_A_2.10.4`、`PD2154_A_6.22.0`（OriginOS 版本线）
- 教程明确要的 **2.8.4**

渠道（按可靠性排序）：
1. **售后**：直接让他们刷 2.8.4，最稳（但售后可能只给刷「出厂版本」或「最新版」）。
2. **ROM乐园 / ROM基地**：付费远程，包和工具他们都有。
3. 公开固件站：filewale.com（`/folders/iqoo-neo-5s-pd2154/16231`）、firmwaredrive.com/folders/7255、vnrom.net —— 这些站有 Cloudflare 人机验证且多为会员制/Google Drive，我实测被 403 挡住，**没能确认 2.8.4 的公开直链**。
4. 酷安服务商：搜「Neo5S 降级」会看到一批收费帖。

> 注意：**没有固件就没有 9008 这条路**。先搞到 2.8.4 的 9008 包（含 `prog_firehose_*` 与 `rawprogram*.xml`），再拆机。

---

## 六、fastboot 解锁（版本达标后，这一节是真正的解锁）

### 6.1 准备
1. 手机：开发者选项 → 打开 **USB 调试**、打开 **OEM 解锁**；USB 连接一律选「传输文件」并允许调试。
2. 电脑装 vivo USB 驱动；把 `refs/viqoo/` 整个目录拷到 Windows（路径不要有空格/中文）。
3. 确认能连：`adb devices` 能看到设备。

### 6.2 进 fastboot
- `adb reboot bootloader`
- 或关机后 **同时按 开机键 + 音量下键**

### 6.3 执行解锁
viQOO 工具箱的做法（已从 `1.启动工具箱.bat` 反解，`main_tool_utf8.txt:883-901`）：

```bat
7z.exe x "vendor.7z" -y
fastboot.exe flash vendor vendor.img        :: 失败不一定影响解锁
fastboot_vivo.exe vivo_bsp unlock_vivo     :: 关键指令，日志无 FAILED = 成功
```

- `fastboot_vivo.exe` 是改装版 fastboot，内置 help 文本：
  - `vivo_bsp unlock_vivo` — unlock bootloader of new Vivo Devices（新机型）
  - `bbk unlock_vivo` — unlock bootloader of old Vivo Devices（老机型）
  - 对应 ROM乐园说的「1 个特殊的 fastboot 文件 + 魔幻的解锁指令」。
- **日志里出现 `Signature`** → 判「方案不适合你的设备或系统版本过高」（说明系统版本没降到位）。
- 其他失败可连续重试（工具源码里失败就是 goto 重来）。

### 6.4 解锁后的现象（正常，别慌）
1. 手机自动重启 → **系统崩溃到 recovery**，提示数据损坏 → 选「清除全部数据」。
2. 重启开机后，开发者选项里 **OEM 解锁变灰不能点 = 解锁成功**。
3. 校验：`fastboot oem device-info` → `Device unlocked: true`；`fastboot getvar unlocked` → `unlocked: yes`。

---

## 七、Root（解锁之后）

1. 提取**与你当前系统版本完全匹配**的 boot.img（从同版本线刷包/卡刷包里拿，版本不对会变砖）。
2. Magisk 修补 → 得到 `magisk_root.img`（推荐 **Magisk 25.2**；兼容不好换 **Alpha** 版）。
3. `fastboot flash boot magisk_root.img`
4. 重启，Magisk App 里确认。

> viQOO 工具箱还有「云端 Boot 库」：输入系统版本号（如 2.8.4）在线下载对应 boot，省得自己找包。

---

## 八、风险清单（动手前必须知道）

| 风险 | 说明 |
|---|---|
| **Anti-Rollback** | vivo 自 Funtouch OS 12 起有 ARB，低于安全版本的固件可能触发 `Rollback protection triggered` 直接关机/变砖（来源为 CSDN 技术文，非官方，可信度中等）。2.8.4 能不能刷，取决于该版本的 ARB 计数。 |
| **数据全清** | 解锁必然清空全部数据，先备份。 |
| **指纹丢失** | 解锁后指纹数据失效，需升级最新系统校准或去售后；**微信/支付宝指纹支付要回锁才能恢复**。 |
| **失保** | 解锁即失去保修，售后可能拒修。 |
| **变砖** | vivo 线刷工具联网验证，砖了通常只能售后用授权 9008 救。 |
| **工具失效** | viQOO 已停更（V2.1.2 后），vivo 可能在服务器端/ABL 侧封堵；`Signature` 报错就是封堵信号。 |
| **9008 授权** | 公版 QFIL 刷不了，必须有带签名的 firehose 或授权工具。 |

---

## 九、一句话执行顺序

```
看版本号
  ├─ ≤2.10.6 → adb reboot bootloader → viQOO 解锁 → 清数据 → Magisk 补 boot
  └─ >2.10.6 → 先搞 2.8.4 的 9008 包
                ├─ 能去售后 → 让售后刷 2.8.4（最稳）
                └─ 自己来 → 拆机短接 9008 → AFTool/第三方工具刷 2.8.4 → 回到上面的解锁流程
```

---

## 十、已核实的关键事实（便于复核）

1. `fastboot_vivo.exe` 内置 `vivo_bsp unlock_vivo` / `bbk unlock_vivo` 指令 —— 本地二进制 strings 验证。
2. `bin/vendor.7z` 解出 `vendor.img` 554,385,408 字节（压缩比极高，几乎全同字节），时间戳 2022-05-22，与漏洞曝光时间吻合。
3. `bin/credits/tester.txt` 含测试员记录 `Neo5S-2.8.4`。
4. `bin/firehose/` 只有 8917/8953/8976 三个老平台 loader，**没有 SM8350** —— 所以 viQOO 自带的「9008 修改分区解锁」方案不适用于 Neo5S，9008 只能靠外部的 PD2154 官方包 + 授权工具。
5. devinfo 解锁原理（leadroyal）：0x10 = bootloader unlocked、0x18 = critical unlocked，需要 firehose 的 `patch` API 绕过 `program` 签名校验，sector 偏移按机型现算。
