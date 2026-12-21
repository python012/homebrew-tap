class KidDict < Formula
  desc "极简英汉词典 · 本地离线、毫秒响应、英美双发音"
  homepage "https://github.com/python012/kid-dict"
  url "https://github.com/python012/kid-dict/releases/download/v1.1.0/kid-dict-v1.1.0.tar.gz"
  sha256 "7b1c24996f5801288440599d4fab3f97cad96e803ca2ef548a64503095d9f6a2"
  license "MIT"

  depends_on "python@3.12"

  def install
    # 将项目全部文件（包含已预建索引的完整词库）安装至独立的 libexec 目录
    libexec.install Dir["*"]

    # 在 bin 目录下生成全局命令行快捷启动脚本 `kid-dict`
    (bin/"kid-dict").write_env_script(
      formula_opt_bin("python@3.12")/"python3.12",
      "#{libexec}/app.py",
      PATH: "#{formula_opt_bin("python@3.12")}:$PATH",
    )
  end

  service do
    run [opt_bin/"kid-dict", "--no-browser"]
    keep_alive false
    working_dir var/"kid-dict"
    log_path var/"log/kid-dict.log"
    error_log_path var/"log/kid-dict.error.log"
  end

  def caveats
    <<~EOS
      📖 小小词典 · 安装成功！

      1. 在终端直接启动并自动打开浏览器：
         kid-dict

      2. 作为 macOS 后台服务管理（可选）：
         brew services start kid-dict

      3. 浏览器查词地址：
         http://127.0.0.1:8765/
    EOS
  end

  test do
    system bin/"kid-dict", "--help"
  end
end
