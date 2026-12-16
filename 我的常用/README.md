# 我的常用

这里只记自己常打开的条目。小学、初中、高中、大学那些目录是原仓库 [TapXWorld/ChinaTextbook](https://github.com/TapXWorld/ChinaTextbook) 的教材，不要改。

个人条目都写在本文件里。这个目录上游没有，用 GitHub 页面上的 **Sync fork**，或运行 `scripts/sync-upstream.sh`，都不会把它删掉。

## 加一条

打开本文件，在「常用列表」下面加一行。

仓库里已经有的书，用相对路径：

```markdown
- [数学一年级上册 · 人教版](<../小学/数学/人教版/义务教育教科书 · 数学一年级上册.pdf>)
```

网上的资料，直接写网址：

```markdown
- [资料名称](https://example.com)
```

自己的 PDF 放进同目录的 `文件/`，再写：

```markdown
- [资料名称](<文件/你的文件.pdf>)
```

单个文件请小于 50MB。超过 100MB 的文件 GitHub 会拒绝。更大的文件按仓库根目录 README 里的拆分办法处理，或只留外部链接，不要提交进 Git。

改完在本页用 GitHub 的编辑按钮提交即可。本地的话：

```bash
git add 我的常用
git commit -m "更新我的常用"
git push
```

## 跟上原仓库

原作者还会更新教材。这个分叉目前只比原仓库少一次 README 修改（Telegram 链接）。

在 GitHub 打开本仓库首页，点 **Sync fork** → **Update branch**。个人目录不用额外处理。

如果提示 README 冲突：保留原仓库的新内容，并确认文件最上面仍有这一段。没有的话，把下面整段贴回 README 最上方。

```markdown
<!-- 我的常用:开始 -->
## 我的常用

自己常看的条目在 [我的常用](我的常用/README.md)。这个目录不在原仓库里，同步时不会被盖掉。原有教材目录保持不动。
<!-- 我的常用:结束 -->
```

本地同步：

```bash
bash scripts/sync-upstream.sh
```

脚本只从 `https://github.com/TapXWorld/ChinaTextbook.git` 的 `master` 合并过来。工作区有未提交修改时会停下来，不会覆盖。

## 常用列表

### 仓库里已有的

写法示例，不需要就删掉：

- [数学一年级上册 · 人教版](<../小学/数学/人教版/义务教育教科书 · 数学一年级上册.pdf>)

### 外部链接

### 自己的文件
