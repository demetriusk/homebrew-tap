cask "story-crop" do
  version "1.0"
  sha256 "ed87f2e728f92ae55845eb1dbc9a381d3864178572930d036c11363c4e7cf439"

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
