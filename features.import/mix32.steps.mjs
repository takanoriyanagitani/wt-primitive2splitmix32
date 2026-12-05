import { Given, Then, When } from "@cucumber/cucumber";

import assert from "node:assert/strict";

Given("the WASM module is instantiated", function () {
  const i = this.instance;
  const ok = null !== i;
  assert(ok);
});

When(
  "I call the exported function {string} with {string}",
  function (funcName, arg1) {
    const f = this.instance?.exports[funcName];
    assert.ok(!!f);
    const parg1 = Number.parseInt(arg1, 16);
    this.result = f(parg1) >>> 0;
  },
);

Then(
  "the result should be {string}",
  function (expected) {
    const pexpected = Number.parseInt(expected, 16);
    assert.equal(this.result, pexpected);
  },
);
