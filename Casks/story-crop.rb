cask "story-crop" do
  version "1.0"
  sha256 "37e8408bd20646c15c0c8f5a18831ba9741d163c987ec9969d95de59d759aa95"

  url "https://github.com/demetriusk/story-crop/releases/download/v#{version}/story-crop.zip"
  name "Story Crop"
  desc "Finder Quick Action to crop images to social media aspect ratios"
  homepage "https://github.com/demetriusk/story-crop"

  depends_on macos: :sonoma

  app "Story Crop.app"
  service "Crop for Story.workflow"

  # The app is signed ad hoc, not notarized.
  preflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{staged_path}}"]
  end

  zap trash: "~/Library/Preferences/local.story-crop.plist"
end
