set -eu
# The same unrelated simnet call fails to compile against both source snapshots.
mv internal/webtransport/session_manager_test.go /tmp/session_manager_test.go
{
  go version
  go list -mod=readonly -f '{{.ImportPath}} {{.Dir}}' github.com/quic-go/quic-go/http3 ./internal/webtransport
  go list -m github.com/quic-go/quic-go
  sha256sum /inputs/change.zip /tmp/commitkin-go-target/http3/response_writer.go internal/webtransport/server.go
} >&2
