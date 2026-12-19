class Regatta < Formula
  desc "A fast, single-binary workspace for many git repos, built for humans and coding agents alike"
  homepage "https://github.com/sarvesh4396/regatta"
  version "0.1.2"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/sarvesh4396/regatta/releases/download/v0.1.2/regatta-aarch64-apple-darwin.tar.xz"
      sha256 "4ef4377ff433abee7a5f598429f14ae983018aabbdd2c0c57fc9c4c12f869f91"
    end
    if Hardware::CPU.intel?
      url "https://github.com/sarvesh4396/regatta/releases/download/v0.1.2/regatta-x86_64-apple-darwin.tar.xz"
      sha256 "e5f3f1c4c01dc03b8c23df079f3543f8ed26f5dc788e442a3b91f615f47638ee"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/sarvesh4396/regatta/releases/download/v0.1.2/regatta-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "4af5fd18b9bc09a8354589f2186846b5a337504e220cff085c1adc41ceba15d9"
    end
    if Hardware::CPU.intel?
      url "https://github.com/sarvesh4396/regatta/releases/download/v0.1.2/regatta-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "d9565ad2a18b6eb1754c61132a7905d5fa45ea8b4e2204074f9c76e11f70cec4"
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
