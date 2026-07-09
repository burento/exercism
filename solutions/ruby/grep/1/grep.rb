module Grep
  def self.grep(pattern, flags, files)
    options = {
      line_numbers: flags.include?("-n"),
      filenames_only: flags.include?("-l"),
      ignore_case: flags.include?("-i"),
      invert: flags.include?("-v"),
      entire_line: flags.include?("-x")
    }

    results = []

    files.each do |file|
      file_matched = false

      IO.foreach(file).with_index(1) do |raw_line, line_number|
        line = raw_line.chomp

        matched = match?(line, pattern, options)
        matched = !matched if options[:invert]

        next unless matched

        if options[:filenames_only]
          file_matched = true
          break
        end

        results << format_line(file, line, line_number, files.length, options)
      end

      results << file if options[:filenames_only] && file_matched
    end

    results.join("\n")
  end

  def self.match?(line, pattern, options)
    if options[:ignore_case]
      line = line.downcase
      pattern = pattern.downcase
    end

    if options[:entire_line]
      line == pattern
    else
      line.include?(pattern)
    end
  end

  def self.format_line(file, line, line_number, file_count, options)
    prefix = ""
    prefix += "#{file}:" 		if file_count > 1
    prefix += "#{line_number}:" if options[:line_numbers]
    "#{prefix}#{line}"
  end

  private_class_method :match?, :format_line
end