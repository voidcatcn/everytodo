import { defineConfig } from "cf/config";

export default defineConfig({
  worker: {
    name: "every-todo-web",
    compatibilityDate: "2026-12-09",
  },
});