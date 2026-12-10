const express = require("express");

const app = express();

app.get("/", (_req, res) => {
  res.send("Hola Mundo");
});

if (require.main === module) {
  const port = process.env.PORT || 3000;
  app.listen(port, () => {
    console.log(`Servidor escuchando en el puerto ${port}`);
  });
}

module.exports = app;
