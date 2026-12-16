class HolosTda < Formula
  desc "Vietoris-Rips persistence and checked degree-Rips modules"
  homepage "https://github.com/t0rsion/holos"
  version "0.10.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/t0rsion/holos/releases/download/v0.10.0/holos-tda-aarch64-apple-darwin.tar.xz"
      sha256 "56790d383b1d4579f8ad009f69df2c6bbd526a90bea6551c8d454a1eadd149ee"
    end
    if Hardware::CPU.intel?
      url "https://github.com/t0rsion/holos/releases/download/v0.10.0/holos-tda-x86_64-apple-darwin.tar.xz"
      sha256 "f417443535c83ff57fbf499a298b71d5c7d6cc8a197f692215311c6f3fc39071"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/t0rsion/holos/releases/download/v0.10.0/holos-tda-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "309aad8817a06fc3e001cd1a2e9d08119a4d7260bae34d9b2bbe431cde641d01"
    end
    if Hardware::CPU.intel?
      url "https://github.com/t0rsion/holos/releases/download/v0.10.0/holos-tda-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "3e0d67872790d8ae5ff2789f82fb7b7c850215713657ece719dfe1300ecba7bc"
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
      bin.install "holos"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "holos"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "holos"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "holos"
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
