cask "paper-screen" do
  version "0.0"
  sha256 "0000000000000000000000000000000000000000000000000000000000000000"

  url "https://github.com/santiagohervella/paper-screen/releases/download/v#{version}/PaperScreen.zip"
  name "PaperScreen"
  desc "Menu bar app that lays a paper texture over every display"
  homepage "https://github.com/santiagohervella/paper-screen"

  depends_on macos: :sonoma

  app "PaperScreen.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/PaperScreen.app"]
    run "/usr/bin/open", args: ["{{appdir}}/PaperScreen.app"]
  end

  uninstall quit: "com.santiagohervella.paper-screen"
end
