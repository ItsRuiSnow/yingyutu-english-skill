# 英语陪练 · yingyutu-english

一个给中文母语者用的 Codex Skill。用英语完成一件小事，听懂一条留言、改约时间，或把邮件里的请求写清楚。陪练会等你回答，针对实际表现给提示，再换个场景让你试一次。

[下载安装包](https://github.com/ItsRuiSnow/yingyutu-english-skill/releases/latest/download/yingyutu-english.zip) · [查看练习方法](skills/yingyutu-english/references/principles.md) · [浏览技能文件](skills/yingyutu-english/SKILL.md)

## 先听一条留言

[听英文留言 05 · 约 11 秒](skills/yingyutu-english/assets/listening/05.wav)

听完再回答一个问题。**你到车站后，应该去哪里找对方？** 如果只听懂了几个词，先记下来，再听一遍。

<details>
<summary>听完了，展开核对</summary>

去咖啡店旁边。留言里提到了两个地方，*The ticket office is closed* 解释了换地方的原因，*I'm waiting by the coffee shop* 才是现在的会合地点。

> Hi, it's Mia. I'm at the station. The ticket office is closed, so I'm waiting by the coffee shop. Come and find me when you get here.

再试一步。假设你还有五分钟到站，用一句英语回复 Mia，确认你会去哪里找她。

</details>

## 安装到 Codex

1. 下载 [yingyutu-english.zip](https://github.com/ItsRuiSnow/yingyutu-english-skill/releases/latest/download/yingyutu-english.zip)，解压后保留整个 `yingyutu-english` 文件夹。
2. 把文件夹放入个人技能目录。使用默认配置时，Windows 的路径为 `%USERPROFILE%\.codex\skills\`，macOS 和 Linux 为 `~/.codex/skills/`。设置过 `CODEX_HOME` 时，使用该目录下的 `skills` 文件夹。
3. 确认文件结构为 `skills/yingyutu-english/SKILL.md`。打开新会话，输入下面这段话。若技能列表尚未刷新，重启 Codex 再试。

```text
$yingyutu-english 陪我练十分钟英语。先用一个生活场景试试我的水平，
每次只给我一个任务。等我说完再纠错，最后换个情境让我自己再说一次。
```

已经下载整个仓库时，直接复制 [skills/yingyutu-english](skills/yingyutu-english) 这个文件夹即可。

## 想练哪一项？

以下每行都可以直接发给 Codex。你也可以贴上自己正在读的文章、写的邮件，或提供一段能访问的音频。

| 目标 | 可以这样开始 |
| --- | --- |
| [制定计划](skills/yingyutu-english/references/principles.md) | `$yingyutu-english 我每天有十五分钟，想在旅行时听懂问路和换乘。先给我一道小测试，再安排一周练习。` |
| [发音与跟读](skills/yingyutu-english/references/pronunciation.md) | `$yingyutu-english 我总把 sit 和 seat 读得很像。带我做一次回音练习，告诉我录完该听哪里。` |
| [语法与长难句](skills/yingyutu-english/references/grammar.md) | `$yingyutu-english 用园丁法教我拆一个长句，先让我找主句谓语，卡住时只提示一步。` |
| [词汇与搭配](skills/yingyutu-english/references/vocabulary.md) | `$yingyutu-english 我认识 run out of，开口时想不起来。设计两个日常场景，让我自己用出来。` |
| [精听与泛听](skills/yingyutu-english/references/listening.md) | `$yingyutu-english 先放一条我还没听过的短留言，等我说完大意，再挑最难的一句听写。` |
| [复述与角色对话](skills/yingyutu-english/references/speaking.md) | `$yingyutu-english 你扮演酒店前台，我想退房后寄存行李。中途加一个意外情况，谈妥后再复盘。` |
| [精读与泛读](skills/yingyutu-english/references/reading.md) | `$yingyutu-english 给我一段短故事。我先猜生词、说大意，再选一句值得精读的句子。` |
| [写作与仿写](skills/yingyutu-english/references/writing.md) | `$yingyutu-english 从 The train was late. 开始，每次追问一个细节，带我写成给同事的消息。` |
| [应试与错题](skills/yingyutu-english/references/exam.md) | `$yingyutu-english 给我一道阅读题。我选完以后，带我逐项比较选项和原文的证据。` |

## 把今天的难点留到下次

结束时说「把今天的难点、我最后说出的句子和下次的第一道题，保存到当前学习目录的 `英语练习记录.md`」。下次在同一目录或附上该记录后使用下面这句。

```text
$yingyutu-english 先读我的英语练习记录。用上次的难点考我，不要先显示参考答案。
```

建议把个人练习记录和录音放在自己的学习目录。也可以只在对话里保留一张简短的复习卡。

## 音频与使用条件

- [8 段内置音频](skills/yingyutu-english/assets/listening)使用原创英文文稿和合成语音，文件可离线播放。01–04 适合短句听写，05–08 适合听留言、抓主旨和复述。
- 自带音频适合起步。练习真实语速或不同口音时，可以换用自己的素材。只有文字时，陪练会给出发音动作和自听方法。点评实际发音需要可听取的录音。
- Windows 用户可选用 [speak.ps1](skills/yingyutu-english/scripts/speak.ps1) 制作新题。脚本使用 Windows PowerShell 5.1、System.Speech 和本机已安装的英语语音。[听力指南](skills/yingyutu-english/references/listening.md)里有调用示例。

这是个人整理的英语练习工具。安装包内含全部教学方法、练习和配套音频，可独立于本仓库使用。
