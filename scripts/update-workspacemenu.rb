#!/usr/bin/env ruby
# Run manually after publishing a signed, stable WorkspaceMenu release.
require "digest"
require "json"
require "open3"
require "tmpdir"
require "rubygems"

Dir.chdir(File.expand_path("..", __dir__))
path = "Casks/workspacemenu.rb"
content = File.read(path)
current = content.match(/^  version "([0-9.]+)"$/)[1]
data, status = Open3.capture2("gh", "api", "repos/cliecy/WorkspaceMenu/releases/latest")
abort "Cannot query GitHub" unless status.success?
release = JSON.parse(data)
tag = release.fetch("tag_name")
abort "Expected stable vX.Y.Z" unless tag.match?(/\Av\d+\.\d+\.\d+\z/) && !release["draft"] && !release["prerelease"]
version = tag.delete_prefix("v")
abort "Refusing a downgrade" if Gem::Version.new(version) < Gem::Version.new(current)
zip = "WorkspaceMenu-#{version}-macOS-universal.zip"
Dir.mktmpdir do |dir|
  system("gh", "release", "download", tag, "-R", "cliecy/WorkspaceMenu", "-D", dir,
         "-p", zip, "-p", "#{zip}.sha256", exception: true)
  sha = Digest::SHA256.file(File.join(dir, zip)).hexdigest
  abort "Bad checksum" unless File.read(File.join(dir, "#{zip}.sha256")).strip == "#{sha}  #{zip}"
  abort "Release changed in place" if current == version && !content.include?(%Q(sha256 "#{sha}"))
  File.write(path, content.sub(/^  version .+$/, %Q(  version "#{version}"))
                          .sub(/^  sha256 .+$/, %Q(  sha256 "#{sha}")))
end
