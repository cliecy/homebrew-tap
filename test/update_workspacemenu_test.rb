#!/usr/bin/env ruby
# Runs scripts/update-workspacemenu.rb on copies of the cask, with a stand-in for gh. Needs no network.
require "digest"
require "fileutils"
require "json"
require "minitest/autorun"
require "open3"
require "tmpdir"

class UpdateWorkspaceMenuTest < Minitest::Test
  ROOT = File.expand_path("..", __dir__)
  URL = 'https://github.com/cliecy/WorkspaceMenu/releases/download/v#{version}/WorkspaceMenu-#{version}'

  def entry(indent, version, build)
    %Q(#{indent}version "#{version}"\n#{indent}sha256 "#{sha(version, build)}"\n\n#{indent}url "#{URL}-#{build}.zip"\n)
  end

  def sha(version, build)
    Digest::SHA256.hexdigest("WorkspaceMenu-#{version}-#{build}.zip\n")
  end

  def one(version)
    %Q(cask "workspacemenu" do\n#{entry("  ", version, "macOS-universal")}  name "WorkspaceMenu"\nend\n)
  end

  def two(three, two)
    <<~RUBY
      cask "workspacemenu" do
        on_arm do
          if MacOS.full_version >= "15.4"
      #{entry("      ", three, "macOS15.4-arm64")}    else
      #{entry("      ", two, "macOS-universal")}    end
        end
        on_intel do
      #{entry("    ", two, "macOS-universal")}  end
        name "WorkspaceMenu"
      end
    RUBY
  end

  # tags: { "v3.0.0" => pre-release? }
  def update(cask, tags)
    Dir.mktmpdir do |dir|
      FileUtils.mkdir_p(%w[Casks scripts bin].map { |name| File.join(dir, name) })
      FileUtils.cp(File.join(ROOT, "scripts/update-workspacemenu.rb"), File.join(dir, "scripts"))
      File.write(File.join(dir, "Casks/workspacemenu.rb"), cask)
      File.write(File.join(dir, "bin/gh"), <<~RUBY)
        #!#{RbConfig.ruby}
        require "digest"
        require "json"
        tags = JSON.parse(#{JSON.generate(tags).dump})
        if ARGV[1] == "list"
          abort "pre-releases must be left out" unless ARGV.include?("--exclude-pre-releases")
          puts JSON.generate(tags.reject { |_, preview| preview }.keys.map { |tag| { tagName: tag } })
        else
          dir = ARGV[ARGV.index("-D") + 1]
          zip = ARGV[ARGV.index("-p") + 1]
          abort "\#{zip} is not in \#{ARGV[2]}" unless zip.start_with?("WorkspaceMenu-\#{ARGV[2].delete_prefix("v")}-")
          File.write(File.join(dir, zip), "\#{zip}\\n")
          File.write(File.join(dir, "\#{zip}.sha256"), "\#{Digest::SHA256.hexdigest("\#{zip}\\n")}  \#{zip}\\n")
        end
      RUBY
      FileUtils.chmod(0o755, File.join(dir, "bin/gh"))
      env = { "PATH" => "#{dir}/bin:#{ENV.fetch("PATH")}" }
      output, status = Open3.capture2e(env, RbConfig.ruby, File.join(dir, "scripts/update-workspacemenu.rb"))
      [File.read(File.join(dir, "Casks/workspacemenu.rb")), status.success?, output]
    end
  end

  def assert_update(expected, cask, tags)
    result, success, output = update(cask, tags)
    assert success, output
    assert_equal expected, result
  end

  def test_one_version
    assert_update one("2.1.1"), one("2.1.0"), { "v2.1.1" => false, "v2.1.0" => false }
    assert_update one("2.1.1"), one("2.1.1"), { "v2.1.1" => false }
    assert_update one("2.10.0"), one("2.9.0"), { "v2.9.0" => false, "v2.10.0" => false }
  end

  def test_version_3_does_not_replace_version_2
    assert_update one("2.1.1"), one("2.1.0"), { "v3.0.0" => false, "v2.1.1" => false }
  end

  def test_two_versions_each_follow_their_own_releases
    tags = { "v3.0.1" => false, "v2.1.2" => false, "v3.0.0" => false, "v2.1.1" => false }
    assert_update two("3.0.1", "2.1.2"), two("3.0.0", "2.1.1"), tags
    assert_update two("3.0.0", "2.1.2"), two("3.0.0", "2.1.1"), tags.reject { |tag, _| tag == "v3.0.1" }
  end

  def test_test_versions_and_pre_releases_are_left_out
    tags = { "v3.1.0-beta.1" => true, "v3.0.1" => true, "v3.0.0" => false, "v2.1.1" => false }
    assert_update two("3.0.0", "2.1.1"), two("3.0.0", "2.1.1"), tags
  end

  # Three kinds of Mac read the cask, but CI runs on one: entries for the same version must not differ.
  def test_the_cask_has_one_download_for_each_version
    entries = File.read(File.join(ROOT, "Casks/workspacemenu.rb"))
                  .scan(/^( *)version "([0-9.]+)"\n\1sha256 "([0-9a-f]{64})"\n\n\1url "([^"]+)"$/)
    refute_empty entries
    entries.map { |entry| entry.drop(1) }.group_by { |version, _| version[/\A\d+/] }.each do |major, found|
      assert_equal 1, found.uniq.length, "version #{major} has entries that differ"
    end
  end

  def test_refused
    {
      "downgrade"        => [one("2.2.0"), { "v2.1.1" => false }],
      "No stable"        => [two("3.0.0", "2.1.1"), { "v2.1.1" => false }],
      "changed in place" => [one("2.1.1").sub(/[0-9a-f]{64}/, "0" * 64), { "v2.1.1" => false }],
      "Cannot read"      => [one("2.1.1").sub("sha256", "sha512"), { "v2.1.1" => false }],
    }.each do |reason, (cask, tags)|
      result, success, output = update(cask, tags)
      refute success, reason
      assert_includes output, reason
      assert_equal cask, result
    end
  end
end
