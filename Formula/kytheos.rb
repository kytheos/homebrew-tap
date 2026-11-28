class Kytheos < Formula
  desc "Kytheos command line: run Kytheos checks from a terminal."
  homepage "https://kytheos.com"
  version "0.1.2"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/kytheos/kytheos/releases/download/v0.1.2/kytheos-cli-aarch64-apple-darwin.tar.xz"
      sha256 "8834afa28860b58fc1048942960488787e5c19dede925484a27ad4e5e3ac22ad"
    end
    if Hardware::CPU.intel?
      url "https://github.com/kytheos/kytheos/releases/download/v0.1.2/kytheos-cli-x86_64-apple-darwin.tar.xz"
      sha256 "b1aa7547056c7f29ec372b5a2057c24b8643b22318a6db0ed1fdd27cb57655d5"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/kytheos/kytheos/releases/download/v0.1.2/kytheos-cli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "68cf1e1cce0f6ce68db800b817db72bd88d6e4eaf5ce4cef2146d5ed2e067e37"
    end
    if Hardware::CPU.intel?
      url "https://github.com/kytheos/kytheos/releases/download/v0.1.2/kytheos-cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "3cd66183fc68a608a2ff06c8ea2b5ca6add960ea31ea5b4b293dc06dc60fc742"
    end
  end
  license "Apache-2.0"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":              {},
    "aarch64-pc-windows-gnu":            {},
    "aarch64-unknown-linux-gnu":         {},
    "x86_64-apple-darwin":               {},
    "x86_64-pc-windows-gnu":             {},
    "x86_64-unknown-linux-gnu":          {},
    "x86_64-unknown-linux-musl-dynamic": {},
    "x86_64-unknown-linux-musl-static":  {},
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
      bin.install "kytheos"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "kytheos"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "kytheos"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "kytheos"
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
