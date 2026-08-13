# celld Go Wasm POC

This POC demonstrates a Durable Object counter running on
[celld](https://github.com/denoland/celld). The counter transition is written in
Go, compiled to WebAssembly with TinyGo, and called by a JavaScript Worker
adapter. Each cell persists its own counter state.

## Deploy

The deployment requires an S3-compatible bucket. Set `CELLD_BUCKET` and
`S3_ENDPOINT`, then run locally with:

```sh
just local
```

The local server listens on `http://localhost:8080`; call
`http://localhost:8080/c/hello` repeatedly to increment the counter.

To deploy on Fly.io, create the app and its Tigris bucket once, then deploy:

```sh
fly launch --no-deploy
fly storage create
fly deploy
```
