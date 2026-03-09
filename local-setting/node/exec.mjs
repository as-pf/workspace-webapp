import process from "node:process";
import { spawn, spawnSync } from "node:child_process";
import browserSync from "browser-sync";

const PROJECT_NAME = process.env.PROJECT_NAME;

if (!PROJECT_NAME) {
  console.error("\x1b[31m[ERROR] PROJECT_NAMEを指定してください。\x1b[0m");
  process.exit();
}

const dockerUp = () => {
  const execDockerUp = spawn("docker compose up -d --build", {
    shell: true,
    stdio: "inherit",
  });

  execDockerUp.on("close", () => {
    startServer();
  });
};

const dockerDown = () => {
  spawnSync("docker compose down --rmi all --volumes --remove-orphans", {
    shell: true,
    stdio: "inherit",
  });
};

const startServer = () => {
  const browserSyncInstance = browserSync.create();

  browserSyncInstance.init({
    ui: false,
    files: [
      {
        match: [`./src/${PROJECT_NAME}/**/*`],
        options: {
          ignored: [],
        },
      },
    ],
    watchEvents: ["add", "change", "unlink"],
    watch: true,
    proxy: {
      target: "https://localhost",
      ws: true,
    },
    https: {
      key: "./local-setting/certificate/localhost-key.pem",
      cert: "./local-setting/certificate/localhost.pem",
    },
    ghostMode: false,
    listen: "localhost",
  });
};

dockerUp();

process.on("SIGINT", () => {
  dockerDown();
  process.exit();
});
