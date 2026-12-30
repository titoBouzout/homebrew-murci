class Murci < Formula
  desc "Native code editor with Sublime syntax highlighting and language servers"
  homepage "https://murci.quack.uy"
  # Built where it is installed: what a Mac did not build itself, it warns about.
  url "https://github.com/titoBouzout/murci.git", tag: "v1.0.1", revision: "afdcda64753d1dead9d46aea56daac59b7838b9f"
  version "1.0.1"
  license "GPL-3.0-or-later"

  on_macos do
    depends_on "rust" => :build
  end

  on_linux do
    depends_on arch: :x86_64

    on_intel do
      url "https://github.com/titoBouzout/murci/releases/download/v1.0.1/murci-linux-x86_64.tar.gz"
      sha256 "0731b22f5bd3640c59fe4b54fad1ee388516ece6fbd2c0882f574ec6e9d0aa2f"
    end
  end

  def install
    if OS.mac?
      system "cargo", "install", *std_cargo_args
    else
      bin.install "murci"
      (share/"applications").install "murci.desktop"
      (share/"icons/hicolor/scalable/apps").install "murci.svg"
    end
  end

  test do
    assert_predicate bin/"murci", :executable?
  end
end
