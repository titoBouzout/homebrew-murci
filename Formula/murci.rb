class Murci < Formula
  desc "Native code editor with Sublime syntax highlighting and language servers"
  homepage "https://murci.quack.uy"
  # Built where it is installed: what a Mac did not build itself, it warns about.
  url "https://github.com/titoBouzout/murci.git", tag: "v1.0.3", revision: "fca26c0b9503f384ab1046dad4d748f1ebfab10a"
  version "1.0.3"
  license "GPL-3.0-or-later"

  on_macos do
    depends_on "rust" => :build
  end

  on_linux do
    depends_on arch: :x86_64

    on_intel do
      url "https://github.com/titoBouzout/murci/releases/download/v1.0.3/murci-linux-x86_64.tar.gz"
      sha256 "3e8a4c49e4d7b61674f98aa6da97996ae9af280884b4abc3253a5514c44ab50a"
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
