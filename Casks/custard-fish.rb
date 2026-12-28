cask "custard-fish" do
  version "0.38.0"
  sha256 "a1a0adeba4f75705570f6da91f137916701dbea825783a971b20f2c2e6a17997"

  url "https://github.com/ManofJELLO/custard-fish/releases/download/v#{version}/CustardFish-#{version}.zip"
  name "Custard Fish"
  desc "Voice assistant in the menu bar for Claude, Codex, Antigravity or OpenCode"
  homepage "https://github.com/ManofJELLO/custard-fish"

  depends_on macos: :ventura
  depends_on arch: :arm64

  # The library that runs the voice on the graphics needs it. `depends_on`
  # knows only whole versions; stopping here, an upgrade puts the old one back.
  preflight do
    raise "Custard Fish needs macOS 13.4 or later: update macOS first" if MacOS.full_version < "13.4"
  end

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
