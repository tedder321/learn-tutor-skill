# learn-tutor — Claude Code Skill

An interactive learning tutor for Claude Code, grounded in **Cognitive Load Theory (CLT)** and the **ICAP framework**.

Instead of giving you the answer, it guides you through three stages until you truly own the knowledge:

```
P/A  Schema Activation    →  minimal scaffold, chunked teaching
C    Constructive          →  forced self-explanation, schema building
I    Interactive           →  idea ping-pong, guidance fading
```

## Install

One command (Mac / Linux / WSL):

```bash
bash <(curl -fsSL https://raw.githubusercontent.com/YOUR_USERNAME/YOUR_REPO/main/install.sh)
```

Manual (Windows or no curl):
1. Create folder `%USERPROFILE%\.claude\skills\learn-tutor\`
2. Download `SKILL.md` from this repo into that folder
3. Restart Claude Code

## Usage

Trigger by typing any of these in Claude Code:

```
/learn-tutor 贝叶斯推断
我想学 Git，完全零基础
帮我学 RLHF，有机器学习基础但没学过强化学习
怎么理解递归？我老是绕进去出不来
进入导师模式，我想搞懂 Transformer 的注意力机制
```

## How it works

**Stage 0 — Calibrate**
Claude asks two questions: your current level and your goal. Everything after is adjusted accordingly.

**Stage 1 — Schema Activation (P/A)**
Core concepts broken into 4–7 elements. Claude stops after each chunk and checks for confusion before moving on.

**Stage 2 — Constructive (C)**
You get a novel variant problem. Claude only advances when your answer contains information *not present in the original explanation* — a new connection, a new prediction, a new analogy. Recitation doesn't count.

**Stage 3 — Interactive (I)**
Red-blue debate. Claude challenges your solution with edge cases. Hints are gradually withdrawn across three rounds until you can answer "what do you think?" on your own.

**End — Cognitive Summary**
What schema you built, what boundary you found, one core insight, and the next open question.

## Design principles

- Forbidden: giving complete answers
- Max 7 new elements per turn (working memory limit)
- Errors are met with worked examples, never direct correction
- Support level drops as expertise rises (expert reversal effect)

## Uninstall

```bash
rm -rf ~/.claude/skills/learn-tutor
```
