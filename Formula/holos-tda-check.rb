class HolosTdaCheck < Formula
  desc "Independent checker for Holos proof and coordinate artifacts"
  homepage "https://github.com/t0rsion/holos"
  version "0.10.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/t0rsion/holos/releases/download/v0.10.0/holos-tda-check-aarch64-apple-darwin.tar.xz"
      sha256 "31ddeb1422441d39439babb2a46ac241f4e89e18507b8027b13ef1e584462e7b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/t0rsion/holos/releases/download/v0.10.0/holos-tda-check-x86_64-apple-darwin.tar.xz"
      sha256 "d7b5c2ac4f0debc5f3cb053e1758f9825c4d3dc4974f223ebf6642be5a1d1659"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/t0rsion/holos/releases/download/v0.10.0/holos-tda-check-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "e05f0d710a17fd5c87573cdbbe433590876eb9326617e80a3282c04189fd5374"
    end
    if Hardware::CPU.intel?
      url "https://github.com/t0rsion/holos/releases/download/v0.10.0/holos-tda-check-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "8cbc1cd9d398e6e0be1a8a4dabfd2f7eda42a328c0876a0b44b0d851255d76b3"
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
      bin.install "holos-check"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "holos-check"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "holos-check"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "holos-check"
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
