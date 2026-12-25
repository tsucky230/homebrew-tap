class Fds < Formula
  desc "Lightweight, fast, keyboard-first TUI file manager"
  homepage "https://tsucky230.github.io/fds/"
  url "https://github.com/tsucky230/fds/archive/refs/tags/v0.8.2.tar.gz"
  sha256 "c5031c82335edd12e50fea6e2d1992ddf48ce9cd3b87be133ef85910543ee646"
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
