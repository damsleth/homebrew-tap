class OwaPiggy < Formula
  include Language::Python::Virtualenv

  desc "Get an Outlook/Graph access token without registering an Azure AD app"
  homepage "https://github.com/damsleth/owa-piggy"
  url "https://github.com/damsleth/owa-piggy/archive/refs/tags/v1.8.0.tar.gz"
  sha256 "48e41b5e3456caf991ba50655304700cdc7993aad1026b3e59207b4c16ac6fd5"
  license "MIT"
  head "https://github.com/damsleth/owa-piggy.git", branch: "main"

  depends_on "python@3.12"

  def install
    virtualenv_install_with_resources
  end

  # Formulae can't depend on casks, so Edge Dev is a caveat, not depends_on.
  def caveats
    <<~EOS
      owa-piggy signs in through a hidden Edge window and prefers Edge Dev,
      so clicking stable Edge in the Dock never lands in that window:
        brew install --cask microsoft-edge@dev
      Existing profiles then need one visible sign-in each:
        owa-piggy reseed --profile <alias> --visual
    EOS
  end

  test do
    assert_match "usage", shell_output("#{bin}/owa-piggy --help")
  end
end
