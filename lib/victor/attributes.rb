module Victor
  # Handles conversion from a Hash of attributes, to an XML string or
  # a CSS string.
  class Attributes
    DASHED_KEYS = Hash.new { |keys, key| keys[key] = key.to_s.tr('_', '-').freeze }

    attr_reader :attributes

    def initialize(attributes = {})
      @attributes = attributes
    end

    def to_s
      out = +''
      attributes.each do |key, value|
        out << ' ' unless out.empty?
        dashed = DASHED_KEYS[key]

        case value
        when Hash
          out << dashed << '="' << Attributes.new(value).to_style << '"'
        when Array
          out << dashed << '="' << value.join(' ') << '"'
        when Integer, Float
          out << dashed << '="' << value.to_s << '"'
        else
          out << dashed << '=' << value.to_s.encode(xml: :attr)
        end
      end
      out
    end

    def to_style
      mapped = attributes.map do |key, value|
        key = key.to_s.tr '_', '-'
        "#{key}:#{value}"
      end

      mapped.join '; '
    end

    def [](key)
      attributes[key]
    end

    def []=(key, value)
      attributes[key] = value
    end
  end
end
