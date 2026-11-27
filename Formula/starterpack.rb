class Starterpack < Formula
  desc "Reusable project setups and refreshable code snippets, vendored from GitHub"
  homepage "https://github.com/joshleaves/starterpack"
  version "0.9.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/joshleaves/starterpack/releases/download/v0.9.0/starterpack-aarch64-apple-darwin"
      sha256 "e6466e34c941ba5b7dec51e47e37a5d66914f21013852e273cb7a2a80ffaca5a"
    else
      url "https://github.com/joshleaves/starterpack/releases/download/v0.9.0/starterpack-x86_64-apple-darwin"
      sha256 "5d8e493aab1f11e4876a98ffd7b57fc45e763f0ec8e625eeff05ca16a5bef344"
    end
  end

  def install
    if Hardware::CPU.arm?
      bin.install "starterpack-aarch64-apple-darwin" => "starterpack"
    else
      bin.install "starterpack-x86_64-apple-darwin" => "starterpack"
    end
  end
end
