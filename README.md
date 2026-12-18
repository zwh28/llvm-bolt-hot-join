# LLVM BOLT 热点汇合块重排

**[阅读设计文档](design.pdf) · [查看代码补丁](bolt-optimization.patch) · [下载 Docker 镜像](https://github.com/zwh28/llvm-bolt-hot-join/releases/download/v1.0/bolt-project.tar) · [全部发布文件](https://github.com/zwh28/llvm-bolt-hot-join/releases/tag/v1.0)**

当两条热路径汇合，哪一条应该直达下一块？这个补丁在 ExtTSP 完成布局后，尝试把汇合块往前驱身边移，或反过来移动前驱。每次都对整个函数重新评分，避免只看到一条边的收益。

![dispatch 函数中块 12、13 移动前后的布局](dispatch_order.png)

本例中，块 11 省去了一次回跳，块 1 也能直接进入块 2。更多顺序执行的机会能否缩短运行时间，可以用下面的镜像验证。

## 一键复现实验

需要支持 Linux amd64 的 Docker。镜像内含主线和修改版 llvm-bolt、插桩运行库、测试程序、输入及运行脚本。首次下载需要联网，运行实验时可断网。GitHub 自动生成的 Source code 压缩包不含镜像，镜像单独存放在 Release 中。

### Linux / WSL

```bash
base=https://github.com/zwh28/llvm-bolt-hot-join/releases/download/v1.0
curl -fL "$base/bolt-project.tar" -o bolt-project.tar
curl -fL "$base/SHA256SUMS" -o SHA256SUMS
grep '  bolt-project.tar$' SHA256SUMS | sha256sum -c -
docker load -i bolt-project.tar
mkdir -p rerun
docker run --rm --network none -v "$PWD/rerun:/results" bolt-project:real-v2 ./run_all.sh
```

### Windows PowerShell

```powershell
Invoke-WebRequest https://github.com/zwh28/llvm-bolt-hot-join/releases/download/v1.0/bolt-project.tar -OutFile bolt-project.tar
if ((Get-FileHash bolt-project.tar).Hash -ne 'b09e2f3d732023ab14e3dafc127160269953717a7291a855a90ad6a88668d40f') { throw 'SHA256 mismatch' }
docker load -i bolt-project.tar
New-Item -ItemType Directory -Force rerun | Out-Null
docker run --rm --network none -v "${PWD}/rerun:/results" bolt-project:real-v2 ./run_all.sh
```

默认先跑 9 个应用任务，再跑 8 个微基准与对照任务。每项预热 3 轮，计时 31 轮。查看 `rerun/real/summary.csv` 和 `rerun/summary.csv`。如需重跑第一批应用实验，请在 Bash 中单独运行以下命令。

```bash
mkdir -p first
docker run --rm --network none -e SUITE=real -e SEED=35017 -e ROUNDS=41 -v "$PWD/first:/results" bolt-project:real-v2 ./run_all.sh
```

## 如何读结果

A 是原程序，B 使用主线 ExtTSP，C 使用关闭新开关的补丁版，D 开启新开关。耗时降幅取 1 − D 组中位耗时 / B 组中位耗时。置信区间基于逐轮 D/B 配对比的中位数，采用 5,000 次自助重采样。

| 已存实验记录 | 轮数 | cJSON 源码校验 B → D | 耗时降幅 |
| --- | ---: | ---: | ---: |
| [第一批应用测量](results/real/summary.csv) | 41 | 50.14 → 45.09 ms | 10.07% |
| [独立输入复测](results/current/real/summary.csv) | 31 | 50.08 → 41.84 ms | 16.46% |

cJSON 使用自编驱动校验由 SQLite 源码构造的 JSON。九项应用任务中，只有这项的两批配对区间都高于零。同次重排还改变了 cJSON_Delete，无法把全部收益单独归给 parse_string。不同主机上的计时可能不同。

各目录保留逐轮数据 raw.csv、汇总 summary.csv、命中统计 coverage.csv 和代码段校验 build.csv。[微基准与对照](results/current/summary.csv) 与 [字符扫描反汇编](results/real/check-parse_stringD.asm) 可用于对照报告。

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
