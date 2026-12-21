provides :ensure_parameter

property :file_path, String, name_property: true
property :line, String, required: true
property :match, String, required: true

action :create do
  file_path = new_resource.file_path
  line = new_resource.line
  match_pattern = new_resource.match

  ruby_block "update_line_in_#{file_path}" do
    block do
      raise "ensure_parameter: file not found: #{file_path}" unless ::File.exist?(file_path)

      regex = /#{match_pattern}/
      lines = ::File.readlines(file_path)
      new_lines = lines.map { |l| l.match?(regex) ? "#{line}\n" : l }

      ::File.write(file_path, new_lines.join) if new_lines != lines
    end
  end
end
