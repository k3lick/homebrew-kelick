# Homebrew formula for kelick — tap-ready.
# Publish route: create GitHub repo k3lick/homebrew-kelick, put this file
# at Formula/kelick.rb. Users then run:
#   brew tap k3lick/kelick && brew install kelick
# Official homebrew-core inclusion is separate and stricter (notability,
# stable tagged releases, audit --strict, no self-submission shortcuts);
# a personal tap needs no approval and no fee.
class Kelick < Formula
  include Language::Python::Virtualenv

  desc "Obi Emeka (Kelick) bio, works, links and KELICK services in your terminal"
  homepage "https://kelickhub.com.ng"
  url "https://files.pythonhosted.org/packages/cd/73/379f245856a0914aa91aeb40590906fdd2a2cc3926649fddfe6060a4276e/kelick-1.3.1.tar.gz"
  sha256 "26bc934bdc656865722a4c2faf3963120784baf54f2bead9b605ce0b9e40782f"
  license "MIT"

  depends_on "python@3.12"

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/kelick --version")
    assert_match "KELICK", shell_output("#{bin}/kelick prices")
  end
end
