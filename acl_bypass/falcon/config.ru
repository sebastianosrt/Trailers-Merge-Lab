run do |env|
	headers = env.select { |k, _| k.start_with?('HTTP_') }
				.map do |key, value|
					header_name = key.sub(/^HTTP_/, '').split('_').map(&:capitalize).join('-')
					"#{header_name}: #{value}"
				end
	
    [200, { 'Content-Type' => 'text/plain' }, [headers.join("\n")]]
end

