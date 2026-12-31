class Murci < Formula
  desc "Native code editor with Sublime syntax highlighting and language servers"
  homepage "https://murci.quack.uy"
  # Built where it is installed: what a Mac did not build itself, it warns about.
  url "https://github.com/titoBouzout/murci.git", tag: "v1.0.2", revision: "0bdaff06401045157d48f639b1fb542d3e967aea"
  version "1.0.2"
  license "GPL-3.0-or-later"

  on_macos do
    depends_on "rust" => :build
  end

  on_linux do
    depends_on arch: :x86_64

    on_intel do
      url "https://github.com/titoBouzout/murci/releases/download/v1.0.2/murci-linux-x86_64.tar.gz"
      sha256 "eb81fdd6bdce235b1bfdd8431840ae36acb044f876aced7bb1075ceee6da0138"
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
