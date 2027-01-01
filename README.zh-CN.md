> **译者说明**：本文为 [XAMPPRocky/tokei](https://github.com/XAMPPRocky/tokei) 官方英文 README（`master` 分支，对应 v15.0.0）的完整中文翻译。命令、代码块、示例输出与语言列表保留英文原文，以便与实际程序输出对照。全部安装命令已于 2027-01-01 逐条实测与核验，核验结果见本 Pull Request 描述；其中一条 `winget` 命令已失效，已在安装章节明确标注。

# Tokei ([時計](https://en.wiktionary.org/wiki/%E6%99%82%E8%A8%88))
[![Mean Bean CI](https://github.com/XAMPPRocky/tokei/workflows/Mean%20Bean%20CI/badge.svg)](https://github.com/XAMPPRocky/tokei/actions?query=workflow%3A%22Mean+Bean+CI%22)
[![Help Wanted](https://img.shields.io/github/issues/XAMPPRocky/tokei/help%20wanted?color=green)](https://github.com/XAMPPRocky/tokei/issues?q=is%3Aissue+is%3Aopen+label%3A%22help+wanted%22)
[![Documentation](https://docs.rs/tokei/badge.svg)](https://docs.rs/tokei/)
![](https://img.shields.io/crates/d/tokei?label=downloads%20%28crates.io%29)
![](https://img.shields.io/github/downloads/xampprocky/tokei/total?label=downloads%20%28GH%29)
![](https://img.shields.io/homebrew/installs/dy/tokei?color=brightgreen&label=downloads%20%28brew%29)
![Chocolatey Downloads](https://img.shields.io/chocolatey/dt/tokei?label=Downloads%20(Chocolately))
[![dependency status](https://deps.rs/repo/github/XAMPPRocky/tokei/status.svg)](https://deps.rs/repo/github/XAMPPRocky/tokei)
[![Packaging status](https://repology.org/badge/tiny-repos/tokei.svg)](https://repology.org/project/tokei/versions)


Tokei 是一个显示代码统计信息的程序。它会展示文件数量、这些文件中的总行数，以及按语言分组的代码行、注释行与空行数量。

## 示例
```console
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
 Language            Files        Lines         Code     Comments       Blanks
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
 BASH                    4           49           30           10            9
 JSON                    1         1332         1332            0            0
 Shell                   1           49           38            1           10
 TOML                    2           77           64            4            9
───────────────────────────────────────────────────────────────────────────────
 Markdown                5         1355            0         1074          281
 |- JSON                 1           41           41            0            0
 |- Rust                 2           53           42            6            5
 |- Shell                1           22           18            0            4
 (Total)                           1471          101         1080          290
───────────────────────────────────────────────────────────────────────────────
 Rust                   19         3416         2840          116          460
 |- Markdown            12          351            5          295           51
 (Total)                           3767         2845          411          511
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
 Total                  32         6745         4410         1506          829
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
```

## [API 文档](https://docs.rs/tokei)

## 目录

- [特性](#特性)
- [安装](#安装)
    - [包管理器](#包管理器)
    - [手动安装](#手动安装)
- [配置](#配置)
- [如何使用 Tokei](#如何使用-tokei)
- [选项](#选项)
- [支持的语言](#支持的语言)
- [变更日志](CHANGELOG.md)
- [常见问题](#常见问题)
- [官方源](#官方源)
- [版权与许可](#版权与许可)

## 特性

- Tokei **非常快**，数秒内即可统计数百万行代码。
  可查看 [11.0.0 发布说明](https://github.com/XAMPPRocky/tokei/releases/v11.0.0) 了解 Tokei 与其他工具的速度对比。

- Tokei **准确**，能正确处理多行注释、嵌套注释，并且不会把字符串中的注释标记算作注释，从而提供准确的代码统计。

- Tokei 支持极其广泛的语言，涵盖 **150 多种**语言及其各类扩展名。

- Tokei 可输出多种格式（**CBOR**、**JSON**、**YAML**），便于保存与复用；还可以把之前运行的统计结果与另一组结果合并。

- Tokei 可在 **Mac**、**Linux** 和 **Windows** 上运行。各平台的获取方式见[安装说明](#安装)。

- Tokei 同时也是一个**库**，可轻松集成到其他项目中。

- Tokei 支持带颜色与不带颜色输出：把环境变量 `NO_COLOR` 设为 `1` 即输出黑白结果。

## 安装

### 包管理器

#### Unix
```console
# Alpine Linux (since 3.13)
apk add tokei
# Arch Linux
pacman -S tokei
# Cargo
cargo install tokei
# Conda
conda install -c conda-forge tokei
# Fedora
sudo dnf install tokei
# FreeBSD
pkg install tokei
# NetBSD
pkgin install tokei
# Nix/NixOS
nix-env -i tokei
# OpenSUSE
sudo zypper install tokei
# Void Linux
sudo xbps-install tokei
```

#### macOS
```console
# Homebrew
brew install tokei
# MacPorts
sudo port selfupdate
sudo port install tokei
```

#### Windows
```console
# Winget
winget install XAMPPRocky.tokei
# Scoop
scoop install tokei
```

> **译者核验注（2027-01-01）**：上述命令中，除 Windows 的 `winget install XAMPPRocky.tokei` **已失效**（winget-pkgs 仓库中已无该包清单）外，其余全部有效。Windows 用户可改用 Scoop 或从 Releases 下载预编译二进制；Chocolatey 也有 `tokei` 包。

### 手动安装

#### 下载预编译二进制

你可以在 [releases 页面](https://github.com/XAMPPRocky/tokei/releases)下载预编译二进制文件。

#### 从源码构建

也可以从源码构建并安装（需要最新稳定版 [Rust] 编译器）：
```console
cargo install --git https://github.com/XAMPPRocky/tokei.git tokei
```

[rust]: https://www.rust-lang.org


## 配置

Tokei 支持[配置文件]，用于更改默认行为。文件名可以是 `tokei.toml` 或 `.tokeirc`。目前 Tokei 会在三个位置查找该文件：当前目录、家目录与配置目录。

## 如何使用 Tokei

#### 基本用法

这是使用 tokei 的基本方式，会统计 `./foo` 及其所有子文件夹中的代码：

```shell
$ tokei ./foo
```

[configuration]: ./tokei.example.toml

#### 多个文件夹

要在一次调用中统计多个文件夹，只需列出所有希望 tokei 检查的目录：

```shell
$ tokei ./foo ./bar ./baz
```

#### 排除文件夹

Tokei 会遵循所有 `.gitignore` 与 `.ignore` 文件，还可以使用 `--exclude` 选项排除其他文件；`--exclude` 的语义与 `.gitignore` 相同。

```shell
$ tokei ./foo --exclude *.rs
```

也可以把要排除的路径写入 `.tokeignore` 文件，使用与 .gitignore 相同的[语法](https://git-scm.com/docs/gitignore)。

#### 排序输出

默认情况下 tokei 按语言名称字母序排序，使用 `--sort` 也可以按任意列排序：

`blanks, code, comments, lines`

```shell
$ tokei ./foo --sort code
```

#### 输出单个文件统计

默认情况下 tokei 只输出各语言的汇总；加上 `--files` 选项后，还会输出每个文件的统计信息。

```shell
$ tokei ./foo --files
```

#### 输出为其他格式

Tokei 通常输出适合终端阅读的友好格式。通过 `--output` 选项也可输出更便于导入其他程序的格式。

**注意：** 此版本 tokei 编译时未包含任何序列化格式；要启用序列化，请使用对应的 features 标志重新安装 tokei：

```shell
  ALL:
  cargo install tokei --features all

  CBOR:
  cargo install tokei --features cbor

  YAML:
  cargo install tokei --features yaml
```

**目前支持的格式**
- JSON `--output json`
- YAML `--output yaml`
- CBOR `--output cbor`

```shell
$ tokei ./foo --output json
```

#### 读取已保存的统计格式

Tokei 还可以把此前导出的统计结果读入并合并到当前运行中。可以传入文件路径、作为选项值的格式，或从 stdin 读取。

```shell
$ tokei ./foo --input ./stats.json
```

## 选项

```
USAGE:
    tokei [FLAGS] [OPTIONS] [--] [input]...

FLAGS:
    -f, --files               Will print out statistics on individual files.
    -h, --help                Prints help information
        --hidden              Count hidden files.
    -l, --languages           Prints out supported languages and their extensions.
        --no-ignore           Don't respect ignore files (.gitignore, .ignore, etc.). This implies --no-ignore-parent,
                              --no-ignore-dot, and --no-ignore-vcs.
        --no-ignore-dot       Don't respect .ignore and .tokeignore files, including those in parent directories.
        --no-ignore-parent    Don't respect ignore files (.gitignore, .ignore, etc.) in parent directories.
        --no-ignore-vcs       Don't respect VCS ignore files (.gitignore, .hgignore, etc.), including those in parent
                              directories.
    -V, --version             Prints version information
    -v, --verbose             Set log output level:
                                          1: to show unknown file extensions,
                                          2: reserved for future debugging,
                                          3: enable file level trace. Not recommended on multiple files

OPTIONS:
    -c, --columns <columns>       Sets a strict column width of the output, only available for terminal output.
    -e, --exclude <exclude>...    Ignore all files & directories matching the pattern.
    -i, --input <file_input>      Gives statistics from a previous tokei run. Can be given a file path, or "stdin" to
                                  read from stdin.
    -o, --output <output>         Outputs Tokei in a specific format. Compile with additional features for more format
                                  support. [possible values: cbor, json, yaml]
    -s, --sort <sort>             Sort languages based on column [possible values: files, lines, blanks, code, comments]
    -t, --type <types>            Filters output by language type, separated by a comma. i.e. -t=Rust,Markdown

ARGS:
    <input>...    The path(s) to the file or directory to be counted.
```

## Docker 版本

Tokei 提供了一个基于 `alpine` 的小型 Docker 镜像，可通过 [earthly](https://github.com/earthly/earthly) 构建：
```bash
earthly +docker
```

构建完成后，可这样运行镜像：
```bash
docker run --rm -v /path/to/analyze:/src tokei .
```

或者，只分析当前文件夹（Linux）：
```bash
docker run --rm -v $(pwd):/src tokei .
```

## 支持的语言

如果你想为 tokei 添加某种语言，欢迎提交 Pull Request。语言定义在 [`languages.json`](./languages.json) 中，如何添加与测试语言见 [CONTRIBUTING.md](./CONTRIBUTING.md)。

```
Abap
ActionScript
Ada
Agda
Alex
Alloy
APL
Asn1
Asp
AspNet
Assembly
AssemblyGAS
ATS
Autoconf
AutoHotKey
Automake
AWK
Bash
Batch
Bazel
Bean
Bicep
Bitbake
BQN
BrightScript
C
C3
Cabal
Cassius
Ceylon
CHeader
Cil
Clojure
ClojureC
ClojureScript
CMake
Cobol
CoffeeScript
Cogent
ColdFusion
ColdFusionScript
Coq
Cpp
CppHeader
Crystal
CSharp
CShell
Css
Cuda
CUE
Cython
D
D2
DAML
Dart
DeviceTree
Dhall
Dockerfile
DotNetResource
DreamMaker
Dust
Ebuild
EdgeDB
Edn
Elisp
Elixir
Elm
Elvish
EmacsDevEnv
Emojicode
Erlang
Factor
FEN
Fish
FlatBuffers
ForgeConfig
Forth
FortranLegacy
FortranModern
FreeMarker
FSharp
Fstar
GDB
GdScript
GdShader
Gherkin
Gleam
Glsl
Go
Graphql
Groovy
Gwion
Hamlet
Handlebars
Happy
Hare
Haskell
Haxe
Hcl
Hex
Hex0
Hex1
Hex2
HiCAD
hledger
Hlsl
HolyC
Html
Hy
Idris
Ini
IntelHex
Isabelle
Jai
Janet
Java
JavaScript
Jq
Json
Jsx
Julia
Julius
Just
KakouneScript
KaemFile
Koka
Kotlin
Lean
Less
Lingua Franca
LinkerScript
Liquid
Lisp
LLVM
Logtalk
Lua
Lucius
M1Assembly
Madlang
Max
Makefile
Markdown
Mdx
Meson
Mint
Mlatu
ModuleDef
MonkeyC
MoonScript
MsBuild
Mustache
Nim
Nix
NotQuitePerl
NuGetConfig
Nushell
ObjectiveC
ObjectiveCpp
OCaml
Odin
OpenSCAD
OpenQASM
Org
Oz
Pascal
Perl
Perl6
Pest
Phix
Php
Po
Poke
Polly
Pony
PostCss
PowerShell
Processing
Prolog
Protobuf
PRQL
PSL
PureScript
Pyret
Python
Qcl
Qml
R
Racket
Rakefile
Razor
Renpy
ReStructuredText
RON
RPMSpecfile
Ruby
RubyHtml
Rust
Sass
Scala
Scheme
Scons
Sh
ShaderLab
Slang
Sml
Solidity
SpecmanE
Spice
Sql
SRecode
Stata
Stratego
Svelte
Svg
Swift
Swig
SystemVerilog
Slint
Tact
Tcl
Templ
Tex
Text
Thrift
Toml
Tsx
Twig
TypeScript
UMPL
UnrealDeveloperMarkdown
UnrealPlugin
UnrealProject
UnrealScript
UnrealShader
UnrealShaderHeader
UrWeb
UrWebProject
Vala
VB6
VBScript
Velocity
Verilog
VerilogArgsFile
Vhdl
VimScript
VisualBasic
VisualStudioProject
VisualStudioSolution
Vue
WebAssembly
Wolfram
Xaml
XcodeConfig
Xml
XSL
Xtend
Yaml
ZenCode
Zig
ZoKrates
Zsh
```

## 常见问题

### Tokei 说我有大量 D 语言代码，但我确定没有 D 代码！

这通常是 `gcc` 生成了 `.d` 依赖文件所致。在 D 语言社区改用其他扩展名之前，你可以用 `-e --exclude` 选项排除 `.d` 文件：

```
$ tokei . -e *.d
```

## 官方源

本仓库的官方源托管在 [GitHub](https://github.com/XAMPPRocky/tokei)。如果你有 GitHub 账号，请在那里提交 issue 与 Pull Request。

## 相关工具

- [tokei-pie](https://github.com/laixintao/tokei-pie)：将 tokei 的输出渲染为交互式旭日图。

## 版权与许可
(C) Copyright 2015 by XAMPPRocky and contributors

完整贡献者名单见[贡献者图谱](https://github.com/XAMPPRocky/tokei/graphs/contributors)。

Tokei 同时以 MIT 许可证与 Apache License (Version 2.0) 发布。

详情见 [LICENCE-APACHE](./LICENCE-APACHE)、[LICENCE-MIT](./LICENCE-MIT)。
