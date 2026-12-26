cask "custard-fish" do
  version "0.32.0"
  sha256 "c1ef6ad6caa13ff24fc8cefaeb8d6696882fc42833f2cd3e99e0cc20fde49347"

  url "https://github.com/ManofJELLO/custard-fish/releases/download/v#{version}/CustardFish-#{version}.zip"
  name "Custard Fish"
  desc "Voice assistant in the menu bar for Claude, Codex, Antigravity or OpenCode"
  homepage "https://github.com/ManofJELLO/custard-fish"

  depends_on macos: :ventura
  depends_on arch: :arm64

  app "CustardFish.app"
  binary "#{appdir}/CustardFish.app/Contents/MacOS/fsc"

  # Signed ad hoc, not by a developer ID: without this, Gatekeeper won't
  # open it.
  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "{{appdir}}/CustardFish.app"],
        must_succeed: false
  end

  # `brew uninstall --zap` also removes settings, memory, models and the log.
  zap trash: "~/Library/Application Support/fsc"
end
