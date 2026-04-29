# 中英文论文模板

这是一个适合 Overleaf 使用的中英文 LaTeX 论文模板，结构尽量简单，重点是保证中文和英文都能正常编译，并且目录清晰、方便继续扩展。

## `preamble.tex` 的作用

`preamble.tex` 是导言区文件，主要放一些全局设置和常用宏包，比如：

- 页面边距和纸张大小
- 图片、公式、表格相关宏包
- 超链接颜色设置
- 段落缩进与段间距
- 图片默认搜索路径

这样做的好处是把通用配置集中管理，`main.tex` 会更干净，后续修改样式也只需要改这一处。

如果你要改论文的版式参数，优先修改这里，比如页面边距、超链接颜色、图片默认路径、段落间距等。

## 文件结构

- `main.tex`：主入口文件，编译时从这里开始
- `preamble.tex`：全局宏包和版式设置
- `sections/`：正文按章节拆分
	- `abstract.tex`：摘要
	- `introduction.tex`：绪论
	- `method.tex`：方法
	- `experiment.tex`：实验
	- `conclusion.tex`：结论
- `figures/`：图片文件夹，建议把论文插图放这里
- `images/`：备用图片文件夹
- `bibliography/`：参考文献数据库
- `output/`：编译输出或导出的文件

## 怎么使用

1. 打开 `main.tex` 开始写作。
2. 如果要改全局排版，比如页边距、引用颜色、图片路径，修改 `preamble.tex`。
3. 如果要新增章节，可以在 `sections/` 里继续添加 `.tex` 文件，然后在 `main.tex` 里用 `\input{...}` 引入。
4. 图片建议放在 `figures/` 或 `images/` 中，然后直接用 `\includegraphics` 插入。
5. 参考文献写入 `bibliography/references.bib`，正文里用 `\cite{...}` 引用。

## 如何修改配置

这个模板把不同类型的配置分开了，按下面改最方便：

- 改页面排版、宏包、图片路径、段落样式：修改 `preamble.tex`
- 改章节顺序、增删章节：修改 `main.tex`
- 改章节正文内容：修改 `sections/` 下对应 `.tex` 文件
- 改参考文献条目：修改 `bibliography/references.bib`

本项目当前不包含工作区级别的强制编译配置（例如将输出重定向到 `output/`）。

默认行为：

- 在本地使用 `latexmk -xelatex main.tex` 或其他编译器时，生成的辅助和输出文件会放在项目根目录（除非你或你的编辑器/平台另外配置）。

如果你使用 VS Code + LaTeX Workshop 并希望自定义编译行为，例如把输出放到特定目录或使用自定义 recipe，请在工作区创建 `.vscode/settings.json`，或告诉我我可以帮你生成一份工作区配置。

## 编译方式

本模板使用 XeLaTeX 编译。


- 本地编译：直接运行 `latexmk -xelatex main.tex`
- Overleaf：上传整个项目后，把编译器切换为 XeLaTeX

编译后生成的文件会默认写入项目根目录（除非你在本地额外配置了输出目录）。
## 导出为 Word 文档

如果你需要输出 Word 格式（`.docx`），可以用 pandoc 进行转换。

### 安装 pandoc

- **Ubuntu/Debian**：`sudo apt-get install pandoc`
- **macOS**：`brew install pandoc`
- **Windows**：访问 [https://pandoc.org/installing.html](https://pandoc.org/installing.html) 下载安装器

### 转换方法

#### 方式 1：命令行

```bash
bash scripts/convert-to-docx.sh
```

输出文件为 `main.docx`（在项目根目录）。

#### 方式 2：VS Code 任务（推荐）

1. 打开 VS Code 命令面板（`Ctrl+Shift+P` 或 `Cmd+Shift+P`）
2. 输入 `Run Task`
3. 选择 `LaTeX: Convert to Word (.docx)`
4. 该任务会先自动编译 LaTeX，再转换成 Word 格式

#### 指定输出目录

如果要把 Word 文档输出到特定目录，可以用：

```bash
bash scripts/convert-to-docx.sh output/
```
## 适合的使用场景

- 中文论文
- 中英双语报告
- 学术作业
- 简单论文初稿

如果你后面要把这个模板进一步改成“标准论文格式”，我也可以继续帮你加封面、摘要页、致谢和附录。