# frozen_string_literal: true

require "bundler/gem_tasks"
require "fileutils"
require "rspec/core/rake_task"

task :clean_build do
  abort "pkg must be a local directory" if File.symlink?("pkg")
  FileUtils.rm_f(Dir.glob("pkg/{bemi,pgstack}-rails-*.gem"))
end

task build: :clean_build

RSpec::Core::RakeTask.new(:spec)

task default: :spec
