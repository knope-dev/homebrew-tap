class Knope < Formula
  desc "Automate developer tasks, like generating changelogs and updating versions"
  homepage "https://knope-dev.github.io/knope/"
  url "https://github.com/knope-dev/knope/archive/refs/tags/knope/v0.24.1.tar.gz"
  sha256 "54233272d62b95537357c9d9eb029694f5a655b6efc6899c5d130522d8c3caf3"
  license "MIT"
  head "https://github.com/knope-dev/knope.git", branch: "main"

  bottle do
    root_url "https://github.com/knope-dev/homebrew-tap/releases/download/knope-0.24.1"
    sha256 cellar: :any, arm64_sequoia: "f3a5978fc70c54e99578d82cb8eec8c80b4762b22a06624d30818b78db87aa20"
    sha256 cellar: :any, x86_64_linux:  "15144f885d667e89ebe17cc404e62da2e54ec63a789b03c7f4a968e9f6701db8"
  end

  depends_on "rust" => :build
  depends_on "zlib"

  def install
    system "cargo", "install", *std_cargo_args(path: "crates/knope")
  end

  test do
    system "#{bin}/knope", "--help"
  end
end
