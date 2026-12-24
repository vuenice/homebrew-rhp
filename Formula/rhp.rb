class Rhp < Formula
  desc "Rust-Powered High-Performance PHP-Family Language and JIT Runtime"
  homepage "https://rhp.dev"
  version "0.2.0-alpha.1"
  license "MIT"

  if OS.linux? && Hardware::CPU.intel?
    url "https://github.com/vuenice/rhp/releases/download/v0.2.0-alpha.1/rhp-v0.2.0-alpha.1-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "4497ebee1609e57c52a064eee747149352b6e3a15e03580550a640ea457105df"
  end

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/vuenice/rhp/releases/download/v0.2.0-alpha.1/rhp-v0.2.0-alpha.1-aarch64-apple-darwin.tar.gz"
    sha256 "5c53fef132b009efadf3cb4b9c5e17e2cecc3e6c9e9521e88ce6c131f562fe66"
  elsif OS.mac? && Hardware::CPU.intel?
    url "https://github.com/vuenice/rhp/releases/download/v0.2.0-alpha.1/rhp-v0.2.0-alpha.1-x86_64-apple-darwin.tar.gz"
    sha256 "9a6edb86f8ded8c53b96f01887dae89f6b9ca7e3d7e3f7867c51e1b44d618c14"
  end

  def install
    bin.install "rhp"
  end

  test do
    assert_match "rhp 0.2.0", shell_output("#{bin}/rhp --version")
  end
end
