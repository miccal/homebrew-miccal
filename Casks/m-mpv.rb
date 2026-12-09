cask "m-mpv" do
  version "0.42.0-dev-g97f1d5071-47133079861,27"

  #url "https://nightly.link/mpv-player/mpv/workflows/build/master/mpv-v#{version.csv.first}-macos-#{version.csv.second}-arm.zip"
  url "https://github.com/mpv-player/mpv/releases/download/git-release/mpv-v#{version.csv.first}-macos-#{version.csv.second}-arm.zip"

  livecheck do
    #url "https://nightly.link/mpv-player/mpv/workflows/build/master"
    url "https://github.com/mpv-player/mpv/releases/tag/git-release"
    regex(/mpv[._-]v(.+)[._-]macos[._-](\d{2})[._-]arm\.zip"/i)
    strategy :page_match do |page, regex|
      page.scan(regex).map do |match|
        match.values_at(0, 1).compact.join(",")
      end
    end
  end

  container nested: "mpv.tar.gz"

  app "mpv.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-d", "com.apple.quarantine", "{{staged_path}}/mpv.app"],
        sudo:         false,
        must_succeed: false,
        print_stderr: false
  end
end
