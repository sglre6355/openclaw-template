// Exits 0 when a Gateway check endpoint reports the given field as true.
// The body is read because the Control UI answers unknown paths with 200.
const [path, field] = process.argv.slice(2);

require("node:http")
  .get(`http://127.0.0.1:18789${path}`, (res) => {
    let body = "";
    res.on("data", (chunk) => (body += chunk));
    res.on("end", () => {
      try {
        process.exit(res.statusCode < 400 && JSON.parse(body)[field] === true ? 0 : 1);
      } catch {
        process.exit(1);
      }
    });
  })
  .on("error", () => process.exit(1));
