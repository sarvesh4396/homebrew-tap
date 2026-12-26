class Regatta < Formula
  desc "A fast, single-binary workspace for many git repos, built for humans and coding agents alike"
  homepage "https://github.com/sarvesh4396/regatta"
  version "0.1.3"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/sarvesh4396/regatta/releases/download/v0.1.3/regatta-aarch64-apple-darwin.tar.xz"
      sha256 "3cc351b3724fa507c71d49a84c56747d313b84c067c5b71f196af5e853eac4ed"
    end
    if Hardware::CPU.intel?
      url "https://github.com/sarvesh4396/regatta/releases/download/v0.1.3/regatta-x86_64-apple-darwin.tar.xz"
      sha256 "31e47d581e5b207591a8dba4197f09d5a6e450e40e5bd0801e7173c5e6dd40b0"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/sarvesh4396/regatta/releases/download/v0.1.3/regatta-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "24e2dcc88eb1c01893ab7259220261709a820e86e1416a89b5e65f166703c53e"
    end
    if Hardware::CPU.intel?
      url "https://github.com/sarvesh4396/regatta/releases/download/v0.1.3/regatta-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "5ad6ec197d26a93c99b5f188d01e2a77b9fed06b6eeb500dcc1a2f808f32037c"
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
