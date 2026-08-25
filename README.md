<div align="center">
  <img src="docs/competitor-canvas-mark.svg" width="88" alt="Competitor Canvas logo" />
  <h1>Competitor Canvas</h1>
  <p><strong>自动调研竞品交互页面，并拼贴成figma画板自由查看</strong></p>
  <p>Evidence-bounded competitor UI research for Codex.</p>

  <p>
    <img alt="Codex Skill" src="https://img.shields.io/badge/Codex-Skill-111111?style=flat-square" />
    <img alt="Offline HTML" src="https://img.shields.io/badge/output-offline%20HTML-C76A2B?style=flat-square" />
    <img alt="Evidence bounded" src="https://img.shields.io/badge/research-evidence--bounded-3E7C73?style=flat-square" />
    <img alt="MIT License" src="https://img.shields.io/badge/license-MIT-58616B?style=flat-square" />
  </p>
</div>

![Competitor Canvas page detail example](docs/bank-marketing-canvas-example.jpg)

<p align="center"><sub>页面详情视图</sub></p>

![Competitor Canvas global canvas overview](docs/bank-marketing-canvas-overview.png)

<p align="center"><sub>无侧边栏的全局画板视图</sub></p>

> 以上两张图来自一次真实使用案例：围绕银行营销策略模拟产品，整理了 **10 个产品、72 张公开界面、55 个流程节点**。画板可以离线打开，支持平移、缩放、企业介绍、页面详情、流程跳转和高清原图切换。

## 它解决什么问题

普通竞品调研经常停在截图文件夹、PPT 拼图或没有出处的功能表。Competitor Canvas 把研究过程和展示结果连成一条链：

1. 从官网、帮助中心、公开视频、论文和公开 Demo 中寻找真实产品界面；
2. 为每张截图记录来源、时间点、页面任务、能证明与不能证明的事项；
3. 区分公开连续流程、研究重建流程和历史界面，避免把孤立截图包装成确定工作流；
4. 生成一份一行一个竞品、可自由缩放的本地 HTML 研究画板；
5. 检查图片清晰度、深链、流程节点、桌面与窄屏交互，以及证据缺口。

## 交付结果

| 产物 | 作用 |
| --- | --- |
| 原始界面资产 | 保留公开来源能提供的最高分辨率，不用 AI 补造细节 |
| 缩略图 | 低倍率浏览时保持画板流畅，高倍率自动切换原图 |
| 证据账本 | 记录 URL、时间点／页码、证据等级、研究边界与缺口 |
| 竞品流程 | 每个节点标记 `observed`、`reconstructed`、`historical` 或 `gap` |
| 离线 HTML 画板 | `file://` 直接运行，无 CDN、无服务端依赖 |
| QA 结果 | 校验数量、路径、链接、JavaScript、浏览器和响应式交互 |

## 画板交互

- 一行对应一个明确的公司产品范围；
- 点击企业名称，查看它做什么、面向谁、为什么纳入研究及流程边界；
- 点击截图，查看页面作用、所在流程和唯一对应来源；
- 点击流程节点，直接跳转到最强界面证据；
- 拖动平移，`Ctrl/Command + 滚轮` 或触控板手势缩放；
- 低倍率加载缩略图，选中或放大时切换公开原图；
- 页面深链和企业深链可直接恢复研究位置。
- 左侧竞品目录和右侧详情都可完整收起，关闭后画布立即使用释放出的宽度；
- 每张截图使用全屏图标进入高清查看，不再显示文字式“放大”按钮。

## 安装

```bash
git clone https://github.com/crisisjungle/competitor-canvas.git
cp -R competitor-canvas/skills/competitor-canvas ~/.codex/skills/
```

重新打开 Codex 会话后，即可通过 `$competitor-canvas` 显式调用。也可以保留默认隐式触发，让 Codex 在竞品界面调研、视觉标杆板和 Figma 式 HTML 画板任务中自动使用它。

## 使用示例

```text
Use $competitor-canvas to research public interfaces for AI market-research
products. Reconstruct each product's visible workflow and build an offline,
zoomable HTML canvas with one row per competitor.
```

```text
使用 $competitor-canvas 调研 Aaru、Simile、MatrAIx 和相邻产品的公开界面。
重点查看客群选择、研究配置、运行、方案比较、解释和报告页面；保留来源、
时间点、证据等级与缺口，最后生成可缩放的本地 HTML 画板。
```

## 证据边界

| 等级 | 公开证据 | 可以安全表达 |
| --- | --- | --- |
| A | 当前官方连续 Demo、教程或帮助流程 | 公开展示了该界面与连续步骤 |
| A- | 当前官方剪辑视频 | 展示了这些状态，但连续性可能经过剪辑 |
| B+ | 官方营销视觉、论文图或孤立截图 | 展示了该状态，不等于完整工作流 |
| B | 官方开源 UI 的本地运行结果 | 该 commit 可本地渲染，不代表托管产品状态 |
| C | 可信第三方照片、评测或会议录像 | 二手来源显示该界面，当前状态未核实 |
| H | 已停用的历史官方界面 | 历史上存在，不写成当前产品能力 |

证据等级只描述“公开界面可见性”，不证明模型准确率、客户效果、数据接入、运行规模、价格或部署能力。

## 仓库结构

```text
competitor-canvas/
├── README.md
├── LICENSE
├── docs/
│   ├── competitor-canvas-mark.svg
│   ├── bank-marketing-canvas-example.jpg
│   └── bank-marketing-canvas-overview.png
└── skills/
    └── competitor-canvas/
        ├── SKILL.md
        ├── agents/openai.yaml
        ├── references/
        │   ├── research-protocol.md
        │   └── canvas-contract.md
        └── scripts/make_thumbnails.sh
```

## 依赖与安全

- 研究阶段需要浏览器和网络访问；生成的画板默认可完全离线运行。
- 缩略图脚本使用 macOS `sips`，或在其他系统回退到 ImageMagick `magick`。
- 不绕过登录、付费墙、访问控制、robots 限制或已接受的服务条款。
- 发布前检查个人信息、客户数据、密钥和素材再分发边界。

本仓库不分发案例中的 72 张第三方原始界面资产。README 截图仅用于说明研究工具的输出形态；其中出现的产品名称和界面归各自权利人所有。

## License

Skill、脚本和仓库原创内容采用 [MIT License](LICENSE)。第三方产品界面和商标不包含在该许可中。
