import { defineConfig } from "astro/config";

export default defineConfig({
  site: "https://shimamatz.github.io",
  outDir: "./docs",
  devToolbar: { enabled: false },
  output: "static",
  trailingSlash: "always",
  build: {
    format: "directory",
  },
});
