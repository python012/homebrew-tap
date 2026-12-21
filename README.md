# Homebrew Tap for python012

这是 [python012](https://github.com/python012) 的个人官方 Homebrew Tap 软件源仓库。

## 可用软件

### 📖 小小词典 · 本地版 (`kid-dict`)
跑在浏览器上的极简英汉词典，无广告、纯离线、毫秒响应。内置 77 万词条 ECDICT 数据，支持英/美标准国际音标与 Kokoro-82M 离线神经网络语音合成发音。

#### 安装

```bash
brew install python012/tap/kid-dict
```

#### 启动

```bash
# 1. 终端直接运行（自动打开浏览器）
kid-dict

# 2. 或者作为后台服务常驻运行
brew services start kid-dict
```

打开浏览器访问 <http://127.0.0.1:8765/> 即可秒开查词。

#### 更新

```bash
brew update
brew upgrade kid-dict
```

#### 卸载

```bash
brew uninstall kid-dict
```
