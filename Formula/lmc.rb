class Lmc < Formula
  desc "An extended Little Man Computer (LMC) interpreter written in Go"
  homepage "https://github.com/sbayfield09/LMC-Interpreter"
  url "https://github.com/sbayfield09/LMC-Interpreter/archive/refs/heads/main.tar.gz"
  version "1.0.0"
  
  # To get this hash, run this in your terminal:
  # curl -sL https://github.com/sbayfield09/LMC-Interpreter/archive/refs/heads/main.tar.gz | shasum -a 256
  sha256 "REPLACE_WITH_SHA256_HASH"

  depends_on "go" => :build

  def install
    # Compiles main.go into a binary named 'lmc' and places it in Homebrew's bin directory
    system "go", "build", "-o", bin/"lmc", "main.go"
  end

  test do
    assert_match "LMC", shell_output("#{bin}/lmc --help", 2)
  end
end
