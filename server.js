const http = require("http");

http.createServer((req, res) => {
    res.end("Welcome to Azure DevOps CI/CD!");
}).listen(process.env.PORT || 3000);