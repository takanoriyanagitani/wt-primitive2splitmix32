import { readFile } from "node:fs/promises";

import { Before } from "@cucumber/cucumber";

const cached = {};

Before(function () {
	if(cached.i){
		this.instance = cached.i;
		return Promise.resolve();
	}

  const pwasmBytes = readFile("./mix32.wasm");
  const pwasm = pwasmBytes.then(WebAssembly.instantiate);
  const pvoid = pwasm.then((wasm) => {
    this.instance = wasm.instance;
		cached.i = wasm.instance;
    return Promise.resolve();
  });

  return pvoid;
});
