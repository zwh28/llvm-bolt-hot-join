# LLVM BOLT 热点汇合块重排 · v2.0

**[阅读设计文档](design.pdf) · [查看代码补丁](bolt-optimization.patch) · [下载 Docker 镜像](https://github.com/zwh28/llvm-bolt-hot-join/releases/download/v2.0/bolt-project.tar) · [全部发布文件](https://github.com/zwh28/llvm-bolt-hot-join/releases/tag/v2.0)**

当两条热路径汇合，哪一条应该直达下一块？这个补丁在 ExtTSP 完成布局后，尝试把汇合块往前驱身边移，或反过来移动前驱。每次都对整个函数重新评分，避免只看到一条边的收益。

![dispatch 函数中块 12、13 移动前后的布局](dispatch_order.png)

本例中，块 11 省去了一次回跳，块 1 也能直接进入块 2。更多顺序执行的机会能否缩短运行时间，可以用下面的镜像验证。

## 一键复现实验

需要支持 Linux amd64 的 Docker。镜像内含主线和修改版 llvm-bolt、插桩运行库、测试程序、输入及运行脚本。首次下载需要联网，运行实验时可断网。GitHub 自动生成的 Source code 压缩包不含镜像，镜像单独存放在 Release 中。

### Linux / WSL

```bash
base=https://github.com/zwh28/llvm-bolt-hot-join/releases/download/v2.0
curl -fL "$base/bolt-project.tar" -o bolt-project.tar
curl -fL "$base/SHA256SUMS" -o SHA256SUMS
grep '  bolt-project.tar$' SHA256SUMS | sha256sum -c -
docker load -i bolt-project.tar
mkdir -p rerun
docker run --rm --network none -v "$PWD/rerun:/results" bolt-project:v2.0 ./run_all.sh
```

### Windows PowerShell

```powershell
Invoke-WebRequest https://github.com/zwh28/llvm-bolt-hot-join/releases/download/v2.0/bolt-project.tar -OutFile bolt-project.tar
if ((Get-FileHash bolt-project.tar).Hash -ne '7e3eccae54c11451c120ad2287355cf7723f8169eb1b95441429f3d181e209fb') { throw 'SHA256 mismatch' }
docker load -i bolt-project.tar
New-Item -ItemType Directory -Force rerun | Out-Null
docker run --rm --network none -v "${PWD}/rerun:/results" bolt-project:v2.0 ./run_all.sh
```

默认执行 14 项应用任务和 8 项微基准与对照。每项预热 3 轮，测量 31 轮。查看 `rerun/real/summary.csv`、`rerun/real/ablation.csv` 和 `rerun/summary.csv`。请给每次实验使用单独的结果目录。一次完整运行通常需要数分钟。

如只想检查 cJSON 的八组消融实验，可在载入镜像后执行下面的命令。

```bash
mkdir -p ablation
docker run --rm --network none -e SUITE=ablation -v "$PWD/ablation:/results" bolt-project:v2.0 ./run_all.sh
```

## v2.0 的实测结果

固定 LLVM 和原始二进制后，我用两套输入比较主线 ExtTSP 与开启重排的版本。新增 cmark、Expat xmlwf 和 Lua 三个上游命令行程序，以及 zlib 无压缩块解码任务。cJSON 使用自编驱动。数据由脚本构造，实测值会随主机和调度情况变化。

| 测试任务 | 首次耗时降幅 | 独立输入复测 |
|---|---:|---:|
| cJSON 校验源码正文 | 13.80% | 13.31% |
| cJSON 校验长链接 | 4.48% | 1.61% |
| zlib 解压 | 0.92% | 0.85% |
| zlib 解码无压缩块 | 2.48% | 2.39% |

这四项的配对区间在两批中都高于零。长链接复测下界仅为 0.012%。cmark 与 xmlwf 均发生重排，但加测后仍未观察到稳定加速。Lua 没有接受重排。所有负向结果也保留在下图和 CSV 中。

![14 项任务的配对中位降幅及 95% 置信区间](results/v2/v2_all.png)

### 从扫描函数追到一条跳转

A 为原程序，B 为主线，C 为补丁版关闭选项，D 为开启完整优化。报告中的降幅为 100% × (1 − D 组中位耗时 / B 组中位耗时)。图中先算逐轮配对比，再计算中位数和 5,000 次自助重采样区间。两者计算顺序不同。

两项 cJSON 校验任务增加了以下四组，选项均与 `--enable-exttsp-refinement` 一起使用。

| 组 | 选项 | 测量目的 |
|---|---|---|
| P | `--exttsp-refine-only=parse_string/1` | 仅重排扫描函数 |
| F | `--exttsp-refine-only=cJSON_Delete` | 仅重排释放函数 |
| N | `--exttsp-refine-no-ties` | 禁用同分规则 |
| T | `--exttsp-refine-target-only` | 只移动目标侧块链 |

单函数开关精确匹配 BOLT 内部名称。源码校验中，只改扫描函数就得到 13.39% 和 13.25% 的耗时降幅。只改释放函数的两批配对区间均跨零。D 和 T 在这个程序上生成相同的代码段，因此这个用例无法单独证明双向搜索的优势。

![源码校验消融对比](results/v2/v2_ablation.png)

## 核查与复现

| 实验 | 容器参数 | 数据 |
|---|---|---|
| 首次 41 轮 | `-e SUITE=real -e ROUNDS=41 -e SEED=62039` | [应用](results/v2/first/real/summary.csv) · [消融](results/v2/first/real/ablation.csv) |
| 复测 31 轮 | 默认参数，种子 80521 | [应用](results/v2/repeat/real/summary.csv) · [消融](results/v2/repeat/real/ablation.csv) · [微基准](results/v2/repeat/summary.csv) |
| 三种新增工具加测 61 轮 | `-e SUITE=new -e ROUNDS=61 -e SEED=91333` | [四个任务](results/v2/extra/real/summary.csv) |

容器参数放在镜像名之前。训练种子为 42，同一批次内各组共用同一份训练数据。Lua 两批采集到的分支计数不同，各批内 B、C、D 的代码段分别一致。原始 CSV 使用负轮号标记预热。仓库中本版数据均在 [results/v2](results/v2)，其他结果目录为上一版记录。

下载本仓库后，在仓库根目录运行 `python3 scripts/verify_v2.py` 可复算 7,104 条计时记录并核对 27 个布局对照。另可查看 [X86 回归日志](results/v2/lit.log)、[专项测试](results/v2/edge.log) 和 [扫描路径反汇编](results/v2/first/real/check-parse_stringP.asm)。

如需重做九个应用程序的布局对照，请在仓库根目录按顺序执行以下 Bash 命令。额外的布局对照脚本随仓库提供，常规八组计时已内置于镜像。

```bash
mkdir -p first
docker run --rm --network none -e SUITE=real -e ROUNDS=41 -e SEED=62039 -v "$PWD/first:/results" bolt-project:v2.0 ./run_all.sh
docker run --rm --network none -v "$PWD/first:/results" -v "$PWD/scripts/layout_controls.py:/lab/layout_controls.py:ro" bolt-project:v2.0 python3 -B layout_controls.py
```


## 应用补丁

实验使用 LLVM 24.0.0git，基于 [3bd152ddbb6df45e0e07d6c9e9eb1573dcfd3dc6](https://github.com/llvm/llvm-project/commit/3bd152ddbb6df45e0e07d6c9e9eb1573dcfd3dc6)。在对应 LLVM 源码树根目录中执行以下命令，把路径换成补丁文件的实际位置。

```bash
git apply --check /path/to/bolt-optimization.patch
git apply /path/to/bolt-optimization.patch
```

补丁含 ReorderAlgorithm.cpp 和 X86 回归测试。构建后使用以下命令启用默认关闭的优化。添加 `--print-exttsp-refinement` 可查看每个函数的候选数量和决策。

```bash
llvm-bolt input --data=profile.fdata --reorder-blocks=ext-tsp --enable-exttsp-refinement -o output.bolt
```

[第三方许可](licenses/) · [发布文件 SHA-256](SHA256SUMS)
