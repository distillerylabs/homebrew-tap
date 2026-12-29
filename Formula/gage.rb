class Gage < Formula
  desc "gage command-line tool: git-backed, age-encrypted secrets and notes (installs the `gage` binary; not a library)"
  homepage "https://github.com/distillerylabs/gage-rs"
  version "0.5.2"
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/distillerylabs/gage-rs/releases/download/v0.5.2/gage-cli-aarch64-apple-darwin.tar.xz"
    sha256 "f456ecd19cc615fa181eaff4da7f61e4da9d70e173fe2505a4dfa51239ead55c"
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/distillerylabs/gage-rs/releases/download/v0.5.2/gage-cli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "6c7d43fff950a68886382fd5858b870a7240c955a5caa0955888c4529ec864c5"
    end
    if Hardware::CPU.intel?
      url "https://github.com/distillerylabs/gage-rs/releases/download/v0.5.2/gage-cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "a90d52fdb83da4a3b113adff35144964927d9b075b4ebbb0b8ba759dce8b48b5"
    end
  end
  license "Apache-2.0"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-unknown-linux-gnu": {},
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
      bin.install "gage"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "gage"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "gage"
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
