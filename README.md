# Raul Daniel Sanchez Sanchez | 2024-1755

## Hola Mundo CI/CD

Aplicacion minima en Node.js + Express para practicar pruebas, Docker y GitHub Actions.

## Ejecutar localmente

```powershell
npm install
npm test
npm start
```

Abre `http://localhost:3000`; la ruta `/` responde `Hola Mundo`.

## Probar Docker

Con Docker Desktop iniciado:

```powershell
docker build -t hola-mundo .
docker run --rm -p 3000:3000 hola-mundo
```
