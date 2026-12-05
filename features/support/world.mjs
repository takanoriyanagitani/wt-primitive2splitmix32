import { setWorldConstructor, World } from "@cucumber/cucumber";

class CustomWorld extends World {
  constructor(options) {
    super(options);

    this.instance = null;
  }
}

setWorldConstructor(CustomWorld);
