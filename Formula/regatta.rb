class Regatta < Formula
  desc "A fast, single-binary workspace for many git repos, built for humans and coding agents alike"
  homepage "https://github.com/sarvesh4396/regatta"
  version "0.1.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/sarvesh4396/regatta/releases/download/v0.1.0/regatta-aarch64-apple-darwin.tar.xz"
      sha256 "2f62bc5523021a1ef8b390baa2f0b16d7decb79ab92fe0933d81578bf4cc5e31"
    end
    if Hardware::CPU.intel?
      url "https://github.com/sarvesh4396/regatta/releases/download/v0.1.0/regatta-x86_64-apple-darwin.tar.xz"
      sha256 "5f315a57374c3bea5210588dde7599df547191d6421b4c21a29a114cbf820d61"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/sarvesh4396/regatta/releases/download/v0.1.0/regatta-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "44d7fcfb17f403f86c11c7f6dbb6ef8b7a0b33f3757ac61a667acb75f4b849f0"
    end
    if Hardware::CPU.intel?
      url "https://github.com/sarvesh4396/regatta/releases/download/v0.1.0/regatta-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "c93055979387783d9bf3f139024ecabdc876af74738889da686869dca72e0614"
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
