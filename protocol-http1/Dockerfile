FROM debian:trixie-slim

WORKDIR /app

ENV DEBIAN_FRONTEND='noninteractive'

RUN apt -y update \
 && apt -y upgrade \
 && apt -y install --no-install-recommends ruby-rubygems make clang-19 llvm-19-dev lld-19 git gcc-14-plugin-dev libclang-rt-19-dev gcc-14 g++-14 busybox vim ncat ca-certificates less

RUN git clone --recurse-submodules "https://github.com/socketry/protocol-http1"

RUN cd protocol-http1 \
 && git pull origin "main" \
 && git checkout "5b2149ccfd938f3e8d91a9b9f182e790fc5ae92b" \
 && sed -e 's/spec.cert.chain/#spec.cert.chain/' -e 's/spec.signing_key/#spec.signing_key/' -i protocol-http1.gemspec \
 && gem build \
 && gem install ./*.gem

COPY server.rb .
CMD ["ruby", "server.rb"]