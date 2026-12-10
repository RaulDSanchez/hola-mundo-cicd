# Hola Mundo CI/CD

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

## Publicar con GitHub Actions

El workflow `.github/workflows/ci-cd.yml` se ejecuta en cada push a `main`: prueba la app, publica `hola-mundo:latest` en Docker Hub y, si existe el secret `RENDER_DEPLOY_HOOK`, solicita el despliegue en Render.

1. Crea el repositorio público `RaulDSanchez/hola-mundo-cicd` en GitHub y configura este repositorio local con ese remoto.
2. Crea un token nuevo de acceso de Docker Hub con permiso de escritura. Si un token se compartió en un chat o quedó expuesto, revócalo y no lo reutilices.
3. Copia `.env.example` a `.env.local` y completa allí los datos nuevos. Ese archivo está excluido de Git y de la imagen Docker; no lo compartas ni lo subas.
4. Con GitHub CLI instalado y autenticado en el repositorio, ejecuta `.\cargar-secrets.ps1`. El script configura los secrets de Actions sin imprimir sus valores.
5. Haz commit y push a `main`. En GitHub, revisa la pestaña **Actions**. Sin `RENDER_DEPLOY_HOOK`, el job `deploy` termina correctamente indicando que se omitió.
6. Para Render, crea un Web Service usando la imagen `docker.io/rauldsanchez/hola-mundo:latest`, copia su Deploy Hook a `RENDER_DEPLOY_HOOK` en `.env.local`, vuelve a ejecutar el script de secrets y haz otro push para activar el despliegue.

El contenedor escucha en el puerto indicado por `PORT` o, en su defecto, en el 3000.
