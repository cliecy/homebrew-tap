#!/usr/bin/env ruby
# Run manually after publishing a signed, stable WorkspaceMenu release.
# The cask can hold one version for every Mac, or two: version 3 where it runs and version 2 for every other Mac.
# Each version gets the newest stable release with the same first number. Pre-releases are never used, and version 3
# is never added here: WorkspaceMenu's scripts/release.sh --promote opens the pull request that does that.
require "digest"
require "json"
require "open3"
require "tmpdir"
require "rubygems"

REPO = "cliecy/WorkspaceMenu"
# A version with its checksum and download, as they follow each other in the cask.
ENTRY = /^( *)version "([0-9.]+)"\n\1sha256 "([0-9a-f]{64})"\n\n\1url "([^"]+)"$/

def newest(tags, major)
  versions = tags.map { |tag| tag[/\Av(#{major}\.\d+\.\d+)\z/, 1] }.compact
  versions.max_by { |version| Gem::Version.new(version) }
end

def checksum(version, zip)
  Dir.mktmpdir do |dir|
    system("gh", "release", "download", "v#{version}", "-R", REPO, "-D", dir,
           "-p", zip, "-p", "#{zip}.sha256", exception: true)
    sha = Digest::SHA256.file(File.join(dir, zip)).hexdigest
    abort "Bad checksum for #{zip}" unless File.read(File.join(dir, "#{zip}.sha256")).strip == "#{sha}  #{zip}"
    sha
  end
end

Dir.chdir(File.expand_path("..", __dir__))
path = "Casks/workspacemenu.rb"
content = File.read(path)
abort "Cannot read the versions in #{path}" if content.scan(ENTRY).length != content.scan(/^ *version "/).length
data, status = Open3.capture2("gh", "release", "list", "-R", REPO, "--limit", "1000",
                              "--exclude-drafts", "--exclude-pre-releases", "--json", "tagName")
abort "Cannot query GitHub" unless status.success?
tags = JSON.parse(data).map { |release| release.fetch("tagName") }

checksums = Hash.new { |known, (version, zip)| known[[version, zip]] = checksum(version, zip) }
updated = content.gsub(ENTRY) do
  indent, current, old_sha, url = Regexp.last_match.captures
  major = current[/\A\d+/]
  version = newest(tags, major) or abort "No stable release of version #{major}"
  abort "Refusing a downgrade from #{current} to #{version}" if Gem::Version.new(version) < Gem::Version.new(current)
  sha = checksums[[version, File.basename(url).gsub('#{version}', version)]]
  abort "Release #{version} changed in place" if current == version && sha != old_sha
  puts "Version #{major}: #{current} -> #{version}"
  %Q(#{indent}version "#{version}"\n#{indent}sha256 "#{sha}"\n\n#{indent}url "#{url}")
end
File.write(path, updated)
