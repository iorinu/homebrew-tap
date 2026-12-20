class Termrain < Formula
  desc "Terminal weather forecast and rain radar TUI (JMA + Open-Meteo, Kitty graphics)"
  homepage "https://github.com/iorinu/termrain"
  version "0.5.2"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/iorinu/termrain/releases/download/v0.5.2/termrain-v0.5.2-aarch64-apple-darwin.tar.gz"
      sha256 "ba364eee7d68cafb782122591f4efde82cce39f69b804b737029344965bed9aa"
    end
    if Hardware::CPU.intel?
      url "https://github.com/iorinu/termrain/releases/download/v0.5.2/termrain-v0.5.2-x86_64-apple-darwin.tar.gz"
      sha256 "2dd3aa224335e8914be172c70fac8abb17e52e9dc1c069ccd4a4cbdf86f14da6"
    end
  end
  if OS.linux? && Hardware::CPU.intel?
    url "https://github.com/iorinu/termrain/releases/download/v0.5.2/termrain-v0.5.2-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "cbcad0846b2ed5b6014f492da568702937782f57a99b3aff2ea1b031ea0ab423"
  end

  def install
    bin.install "termrain"

    # bash / zsh / fish の補完スクリプトを自動生成して所定の場所に置く。
    # `termrain --completion <shell>` が stdout に補完を出すので、
    # Homebrew のヘルパーがそれを拾って install してくれる。
    generate_completions_from_executable(bin/"termrain", "--completion")

    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover = Dir["*"] - doc_files - ["termrain"]
    pkgshare.install(*leftover) unless leftover.empty?
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/termrain --version")
  end
end
