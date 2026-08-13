import counterModule from "./counter.wasm";

const counter = new WebAssembly.Instance(counterModule).exports;
counter._initialize();

export class Counter {
  constructor(state) {
    this.state = state;
  }

  async fetch(request) {
    const current = (await this.state.storage.get("n")) ?? 0;
    const n = counter.increment(current);
    await this.state.storage.put("n", n);
    return Response.json({ n, url: request.url, lang: "go-wasm" });
  }
}

export default {
  async fetch(request, env) {
    const url = new URL(request.url);
    const name = url.pathname.startsWith("/c/")
      ? url.pathname.slice(3) || "default"
      : "default";
    const id = env.COUNTER.idFromName(name);
    return env.COUNTER.get(id).fetch(request);
  },
};
