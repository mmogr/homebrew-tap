# Rendered by scripts/render_homebrew.sh into mmogr/homebrew-tap on each
# stable release. Edit this template in the gglib repository, not the tap.
#
# The gglib command alone, for macOS and Linux. On a Mac the gglib cask
# installs the desktop app with this same command.
class GglibCli < Formula
  desc "Local model runtime and OpenAI-compatible proxy for llama.cpp (command only)"
  homepage "https://github.com/mmogr/gglib"
  version "0.41.3"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/mmogr/gglib/releases/download/v#{version}/gglib-#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "3b1bca72eb3ffba8ce6d8ec68fcd6f734e74afa42f20552c7d699ab91656c594"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/mmogr/gglib/releases/download/v#{version}/gglib-#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "591c90c724fb3fbee6cb5087b98a9c3f5bf09ee7ae70817bd2b2cd27e66516f2"
    end
    depends_on "alsa-lib"
  end

  def install
    bin.install "gglib"
    generate_completions_from_executable(bin/"gglib", "completions")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gglib --version")
  end
end
