---
title: "买完 VPS 的第一小时：零基础初始化清单"
date: 2026-12-20T09:00:00+08:00
lastmod: 2026-12-20T09:00:00+08:00
draft: false
description: "拿到一台全新 VPS 后先别急着装应用。按这份清单把系统更新、SSH、防火墙和登录安全做完，后面能少踩很多坑。"
summary: "新机器到手，很多人第一件事是装面板或跑脚本。更稳的做法是先花二十分钟做基础设置：更新系统、建普通用户、配好 SSH、打开防火墙。这份清单按顺序照着做即可。"
tags: ["VPS", "SSH", "Linux", "安全"]
ShowToc: true
ShowReadingTime: true
ShowPostNavLinks: true
ShowCodeCopyButtons: true
---

> 这篇是 **VPS 系列的第二篇**。假设你已经买好了机器，拿到了 IP、用户名（通常是 `root`）和密码或密钥。

刚买回来的 VPS 就像一间刚交付的毛坯房：能住，但插座没装、门锁还是初始的。先做基础设置，再装应用，后面会省很多事。

下面按顺序做，**每一步都给了可以直接复制的命令**。系统以常见的 Ubuntu 22.04 / 24.04 为例，其他 Debian 系基本一样。

## 准备工作

| 项目 | 说明 |
| --- | --- |
| 一台 VPS | 任意商家，Ubuntu 22.04 或 24.04 |
| 一个 SSH 客户端 | Windows 自带终端、macOS 终端、或 MobaXterm / Termius 都行 |
| 耗时 | 约 20–30 分钟 |
| 费用 | 无，都是系统自带 |

## 第一步：连上服务器

打开终端，输入：

```bash
ssh root@你的服务器IP
```

第一次连接会问你是否信任主机指纹，输入 `yes` 回车；然后输入密码（输入时屏幕不显示，属正常现象）。

<details>
<summary>点开看：SSH 到底是什么？</summary>

SSH 是一种加密的远程登录方式。你可以把它理解成“给你的服务器打一个加密电话”：你在自己电脑上敲的命令，通过加密通道发给服务器执行，别人在网络上截获也看不懂内容。

所以后面我们会做两件事：一是把登录方式从“密码”换成“密钥”，二是把默认端口藏起来，减少被扫描和爆破的概率。

</details>

## 第二步：更新系统

新机器自带的软件包往往不是最新的。先更新：

```bash
apt update && apt upgrade -y
```

如果提示有需要重启的更新，最后再执行：

```bash
reboot
```

重启后重新 SSH 连上去。

## 第三步：创建一个普通用户

一直用 `root` 操作风险较高，日常建议用普通用户，需要管理员权限时再临时提权。

```bash
# 1. 创建用户，把 zhejing 换成你喜欢的名字
adduser zhejing

# 2. 加入 sudo 组
usermod -aG sudo zhejing
```

执行 `adduser` 时会让你设密码和填写一些信息，密码设一个强一点的。

验证新用户可用：

```bash
su - zhejing
whoami
```

应该输出 `zhejing`。然后 `exit` 回到 root。

## 第四步：配置 SSH 密钥登录

密钥登录比密码安全得多，也更方便：以后不用每次输密码。

### 4.1 在你自己的电脑上生成密钥（如果还没有）

在**本机**终端执行：

```bash
ssh-keygen -t ed25519 -C "zhejing-vps"
```

一路回车即可，默认会在 `~/.ssh/` 下生成 `id_ed25519`（私钥，绝不外传）和 `id_ed25519.pub`（公钥，可以给别人）。

### 4.2 把公钥传到服务器

最省事的方法：

```bash
ssh-copy-id zhejing@你的服务器IP
```

Windows 如果提示没有 `ssh-copy-id`，可以手动来：

```bash
# 查看本机公钥内容
cat ~/.ssh/id_ed25519.pub

# 然后在服务器上（以 zhejing 登录后）执行：
mkdir -p ~/.ssh && chmod 700 ~/.ssh
echo "把刚才复制的公钥粘贴到这里" >> ~/.ssh/authorized_keys
chmod 600 ~/.ssh/authorized_keys
```

### 4.3 测试密钥登录

```bash
ssh zhejing@你的服务器IP
```

如果不用输密码就进去了，说明配置成功。

{{< callout tip >}}
**先别急着关闭密码登录**，等确认密钥能正常登录、并且保留一个已登录的窗口兜底之后，再做下一步。
{{< /callout >}}

## 第五步：加固 SSH

编辑配置前先备份：

```bash
sudo cp /etc/ssh/sshd_config /etc/ssh/sshd_config.bak
```

然后修改（用 `sudo nano /etc/ssh/sshd_config`），确认或改成下面这几项：

```bash
# 禁止用密码登录
PasswordAuthentication no

# 禁止 root 直接登录
PermitRootLogin no

# 如果你已经确认密钥登录可用，可以保持默认端口；想进一步减少扫描可改端口
# Port 2222
```

保存后检查配置语法并重启 SSH 服务：

```bash
sudo sshd -t
sudo systemctl restart ssh
```

{{< callout warn >}}
**重启 SSH 服务后，先不要关闭当前窗口**，新开一个终端测试 `ssh zhejing@服务器IP` 能否登录。如果登录不上，回到旧窗口把配置改回去。
{{< /callout >}}

## 第六步：打开防火墙

Ubuntu 自带 `ufw`，默认关闭。先允许 SSH，再启用：

```bash
sudo ufw allow OpenSSH
sudo ufw enable
sudo ufw status
```

如果你在第五步改了 SSH 端口，比如改成 2222，那么要放行新端口：

```bash
sudo ufw allow 2222/tcp
```

## 第七步：看看系统状态

到这里基础设置就完成了。用几条命令认识一下你的新机器：

```bash
# 看内存
free -h

# 看磁盘
df -h

# 看系统版本
lsb_release -a

# 看正在运行的服务
systemctl list-units --type=service --state=running | head -20
```

## 常见问题

<details>
<summary>点开看：改完 SSH 配置后连不上了怎么办？</summary>

别慌，按顺序排查：

1. **旧窗口还开着吗？** 如果还开着，直接改回去：`sudo cp /etc/ssh/sshd_config.bak /etc/ssh/sshd_config && sudo systemctl restart ssh`。
2. **是不是没放行新端口？** 回到商家后台的防火墙/安全组，确认对应端口是放行的。
3. **是不是把密钥搞丢了？** 登录商家后台，一般都有 VNC 或救援模式，可以从网页控制台进去改配置。

最稳妥的习惯：改 SSH 配置时**始终保留一个已登录的窗口**，直到确认新方式能登录为止。

</details>

## 小结

一小时内做完这七步，你的 VPS 就从“裸机”变成了可以放心放东西的状态：

1. 连上服务器
2. 更新系统
3. 建普通用户
4. 配 SSH 密钥
5. 加固 SSH（禁密码、禁 root）
6. 开防火墙
7. 看一眼系统状态

下一篇我们会在这台机器上做点更有意思的事：**把服务真正跑起来**。
