class Regatta < Formula
  desc "A fast, single-binary workspace for many git repos, built for humans and coding agents alike"
  homepage "https://github.com/sarvesh4396/regatta"
  version "0.1.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/sarvesh4396/regatta/releases/download/v0.1.1/regatta-aarch64-apple-darwin.tar.xz"
      sha256 "664ce1d6dd9b1bea5eb5c5af8df3c25caab1f4ba82118120fb86bd759e455876"
    end
    if Hardware::CPU.intel?
      url "https://github.com/sarvesh4396/regatta/releases/download/v0.1.1/regatta-x86_64-apple-darwin.tar.xz"
      sha256 "b7c16c64138e81142f9b23bcd608205108191822f52d4e17a2b53e5a0d25aa6f"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/sarvesh4396/regatta/releases/download/v0.1.1/regatta-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "1776351dbd4d5e374348cb07d6e16ebd433a272d173ab7371f66454330959558"
    end
    if Hardware::CPU.intel?
      url "https://github.com/sarvesh4396/regatta/releases/download/v0.1.1/regatta-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "6ede0c83a5e1fcb8bd7c49ed9c58d5dbd2ffa027c413bac319ada2dc41bb4f26"
    end
  end
  license any_of: ["MIT", "Apache-2.0"]

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin":       {},
    "x86_64-pc-windows-gnu":     {},
    "x86_64-unknown-linux-gnu":  {},
  }.freeze

  def target_triple
    cpu = Hardware::CPU.arm? ? "aarch64" : "x86_64"
    os = OS.mac? ? "apple-darwin" : "unknown-linux-gnu"

    "#{cpu}-#{os}"
  end

  def install_binary_aliases!
    BINARY_ALIASES[target_triple.to_sym].each do |source, dests|
      dests.each do |dest|
        bin.install_symlink bin/source.to_s => dest
      end
    end
  end

  def install
    if OS.mac? && Hardware::CPU.arm?
      bin.install "regatta"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "regatta"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "regatta"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "regatta"
    end

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end
