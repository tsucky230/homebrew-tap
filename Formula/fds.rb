class Fds < Formula
  desc "Lightweight, fast, keyboard-first TUI file manager"
  homepage "https://tsucky230.github.io/fds/"
  url "https://github.com/tsucky230/fds/archive/refs/tags/v0.8.0.tar.gz"
  sha256 "8113e091345140a772e3eb3e4a622b536b7bb7fd6c7f9e402df6c40ec8d63d56"
  license "GPL-3.0-only"
  head "https://github.com/tsucky230/fds.git", branch: "main"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match "fds #{version}", shell_output("#{bin}/fds --version")
  end
end
