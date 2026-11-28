class Kytheos < Formula
  desc "Kytheos command line: run Kytheos checks from a terminal."
  homepage "https://kytheos.com"
  version "0.1.4"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/kytheos/kytheos/releases/download/v0.1.4/kytheos-cli-aarch64-apple-darwin.tar.xz"
      sha256 "e0d7ea0c7fd443f92bf016ce61687e11ffcd3045466b2b9cb40fd1826246db1e"
    end
    if Hardware::CPU.intel?
      url "https://github.com/kytheos/kytheos/releases/download/v0.1.4/kytheos-cli-x86_64-apple-darwin.tar.xz"
      sha256 "3327e5f160ee3c657372d5309a59a0cd7697b7618aa652409661ad4adc143134"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/kytheos/kytheos/releases/download/v0.1.4/kytheos-cli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "004e52676fd25645c9c5c84fabbebfd51752e6eed42f90347d2ed9c195afe212"
    end
    if Hardware::CPU.intel?
      url "https://github.com/kytheos/kytheos/releases/download/v0.1.4/kytheos-cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "6b944290763b647e4ce1735810ccb6a1cc588b9e486698eaa5a84c439e32abe1"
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
