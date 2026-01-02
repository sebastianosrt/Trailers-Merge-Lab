#!/usr/bin/env ruby

require "async"
require "async/http"

ssl_context = OpenSSL::SSL::SSLContext.new
ssl_context.verify_mode = OpenSSL::SSL::VERIFY_NONE
ssl_context.alpn_protocols = ["h2"]

endpoint = Async::HTTP::Endpoint.parse("https://localhost:9292", hostname: "localhost", ssl_context: ssl_context)

Async do
	peer = endpoint.connect

	puts "Connected to #{peer.inspect}"

	# IO Buffering...
	stream = IO::Stream(peer)

	framer = Protocol::HTTP2::Framer.new(stream)
	client = Protocol::HTTP2::Client.new(framer)

	puts "Sending connection preface..."
	client.send_connection_preface

	puts "Creating stream..."
	stream = client.create_stream

	headers = [
		[":scheme", endpoint.scheme],
		[":method", "GET"],
		[":authority", "falcon:8080"],
		[":path", endpoint.path],
		["accept", "*/*"],
		["host", "attacker.com"]
	]

	puts "Sending request on stream id=#{stream.id} state=#{stream.state}..."
	stream.send_headers(headers, Protocol::HTTP2::END_STREAM)
	# stream.send_headers(headers)

	# trailers = [["host", "attacker.com"]]
	# stream.send_headers(trailers, Protocol::HTTP2::END_STREAM)

	puts "Waiting for response..."
	$count = 0

	def stream.process_headers(frame)
		headers = super
		puts "Got response headers: #{headers} (#{frame.end_stream?})"
	end

	def stream.process_data(frame)
		if data = super
			puts "Got response data: #{data.inspect}"
		end
	end

	until stream.closed?
		frame = client.read_frame
	end

	puts "Closing client..."
	client.close
end
