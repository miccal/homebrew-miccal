cask "m-mpv" do
  version "0.42.0-dev-g97f1d5071-47133079861"

  url "https://nightly.link/mpv-player/mpv/workflows/build/master/mpv-v#{version}-macos-27-arm.zip"

  livecheck do
    url "https://nightly.link/mpv-player/mpv/workflows/build/master"
    regex(/mpv[._-]v(.+)[._-]macos[._-]26[._-]arm\.zip"/i)
  end

#  container type: :zip, nested: "mpv-v#{version}-macos-27-arm/mpv.tar.gz"

#  app "mpv.app"

  installer manual: "mpv-v#{version}-macos-27-arm/mpv.tar.gz/mpv.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-d", "com.apple.quarantine", "{{staged_path}}/mpv.app"],
        sudo:         false,
        must_succeed: false,
        print_stderr: false
  end
end
