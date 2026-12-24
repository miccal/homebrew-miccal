cask "m-keepingyouawake" do
  version "1.6.9beta1"

  url "https://github.com/newmarcel/KeepingYouAwake/releases/download/#{version}/KeepingYouAwake-#{version}.zip"

  livecheck do
    url :url
    strategy :github_releases do |json|
      json.map do |release|
        next if release["draft"]

        release["tag_name"]
      end
    end
  end

  app "KeepingYouAwake.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-d", "com.apple.quarantine", "{{staged_path}}/KeepingYouAwake.app"],
        sudo:         false,
        must_succeed: false,
        print_stderr: false
  end
end
