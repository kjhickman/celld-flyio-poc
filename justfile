wasm:
    tinygo build -target=wasm-unknown -no-debug -o counter.wasm ./wasm

test:
    go test ./wasm

deploy: wasm
    celld deploy . --bucket "$$CELLD_BUCKET" --endpoint "$$S3_ENDPOINT" --region "$${AWS_REGION:-auto}"

local: deploy
    celld --bucket "$$CELLD_BUCKET" --endpoint "$$S3_ENDPOINT" --region "$${AWS_REGION:-auto}"
