# AUTO-GENERATED FILE. DO NOT EDIT!
cask "compresso@4.2.0" do
  version "4.2.0"

  on_arm do
    url "https://github.com/codeforreal1/compressO/releases/download/#{version}/CompressO_#{version}_aarch64.dmg"
    sha256 "eb915c7b71751b21e7b59beb488923eac5418f6a50e2bd7b0738e00d5405057e"
  end

  on_intel do
    url "https://github.com/codeforreal1/compressO/releases/download/#{version}/CompressO_#{version}_x64.dmg"
    sha256 "dcd9bcae510e5e46ec44b73676f427011d1975a3c24f68b0ca11f00add3d262b"
  end

  name "CompressO"
  desc "Compress any video/image into a tiny size"
  homepage "https://github.com/codeforreal1/compressO"

  depends_on macos: :ventura # macOS 13 or newer

  # Clears the quarantine flag macOS adds to downloaded apps
  postflight_steps do
    run "/usr/bin/xattr",
        args:           ["-cr", "{{appdir}}/CompressO.app"],
        must_succeed:   false,
        writable_paths: ["CompressO.app"],
        writable_base:  :appdir
  end

  app "CompressO.app"
  # The command line tool (4.1.0 and later), as `compresso`; inside the app it is `compresso-cli`,
  # as `compresso` would clash with the app's `compressO` on a case-insensitive disk
  binary "#{appdir}/CompressO.app/Contents/MacOS/compresso-cli", target: "compresso"

  zap trash: [
    "~/Library/Application Support/com.compresso.app",
    "~/Library/Caches/com.compresso.app",
    "~/Library/Preferences/com.compresso.app.plist",
    "~/Library/Saved Application State/com.compresso.app.savedState",
  ]
end
