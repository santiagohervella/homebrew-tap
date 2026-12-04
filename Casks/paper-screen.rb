cask "paper-screen" do
  version "0.2"
  sha256 "1cf8ba17063586fabb1e04a3754a1d95d217a0092b23e282755d1782d66d5405"

  url "https://github.com/santiagohervella/paper-screen/releases/download/v#{version}/PaperScreen.zip"
  name "PaperScreen"
  desc "Menu bar app that lays a paper texture over every display"
  homepage "https://github.com/santiagohervella/paper-screen"

  depends_on macos: :sonoma

  app "PaperScreen.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/PaperScreen.app"]
  end

  uninstall quit: "com.santiagohervella.paper-screen"
end
