class Kytheos < Formula
  desc "Kytheos command line: run Kytheos checks from a terminal."
  homepage "https://kytheos.com"
  version "0.1.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/kytheos/kytheos/releases/download/v0.1.1/kytheos-cli-aarch64-apple-darwin.tar.xz"
      sha256 "a68bd252a0697073b74b49df58b94adf9f6b25f236970043c0ffc71718ccd065"
    end
    if Hardware::CPU.intel?
      url "https://github.com/kytheos/kytheos/releases/download/v0.1.1/kytheos-cli-x86_64-apple-darwin.tar.xz"
      sha256 "4310e23e996d057a2be24ad5d47c0a67fd74386a7bbb597a894eff8b91bbab06"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/kytheos/kytheos/releases/download/v0.1.1/kytheos-cli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "de6b79496d17ec23b1fb79c62b9fdd89f333b88d0fdee65930030689dddd81cf"
    end
    if Hardware::CPU.intel?
      url "https://github.com/kytheos/kytheos/releases/download/v0.1.1/kytheos-cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "0236f9f1892c3034b2ee6cb7f669bfb10a140e32a7bb22f1aa973daa2276c5dc"
    end
  end
  license "Apache-2.0"

  BINARY_ALIASES = {
    "aarch64-apple-darwin": {},
    "aarch64-pc-windows-gnu": {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin": {},
    "x86_64-pc-windows-gnu": {},
    "x86_64-unknown-linux-gnu": {},
    "x86_64-unknown-linux-musl-dynamic": {},
    "x86_64-unknown-linux-musl-static": {}
  }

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
