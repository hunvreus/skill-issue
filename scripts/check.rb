# frozen_string_literal: true

require "yaml"

Dir.chdir(File.expand_path("..", __dir__))
Encoding.default_external = Encoding::UTF_8
readme = File.read("README.md")
skills = Dir.glob("skills/*/").sort
abort "No skills found" if skills.empty?

skills.each do |dir|
  name = File.basename(dir)
  path = "#{dir}SKILL.md"
  header = File.read(path)[/\A---\r?\n(.+?)\r?\n---\r?\n/m, 1]
  abort "#{path} needs frontmatter" unless header
  data = YAML.safe_load(header)
  unless data.is_a?(Hash) && data.keys.sort == %w[description name] &&
         data["name"] == name && data["description"].is_a?(String) && !data["description"].strip.empty?
    abort "Invalid name or description in #{path}"
  end
  abort "Missing #{name} in README table" unless readme.lines.any? { |line| line.lstrip.start_with?("|") && line.include?("[#{name}](#{path})") }

  config = "#{dir}agents/openai.yaml"
  agent = YAML.safe_load(File.read(config))
  %w[display_name short_description default_prompt].each do |key|
    value = agent.dig("interface", key)
    abort "Missing #{key} in #{config}" unless value.is_a?(String) && !value.strip.empty?
  end
  prompt = agent.dig("interface", "default_prompt")
  abort "Wrong skill in #{config}" unless prompt.match?(/\$#{Regexp.escape(name)}(?![\w-])/)
  implicit = agent.dig("policy", "allow_implicit_invocation")
  abort "Invalid invocation policy in #{config}" unless [true, false].include?(implicit)
  if implicit && data["description"].start_with?("Only on explicit request")
    abort "Explicit-only skill allows implicit invocation in #{config}"
  end
end

Dir.glob(["*.md", "{skills,templates,examples}/**/*.md"]).each do |file|
  File.read(file).scan(/\]\(([^)\s]+)\)/).flatten.each do |link|
    next if link.start_with?("#") || link.match?(/\A[a-z]+:/i)
    target = File.expand_path(link.split("#").first, File.dirname(file))
    abort "#{file} links to missing #{link}" unless File.exist?(target)
  end
end

puts "Checked #{skills.size} skills, README entries and local Markdown paths."
