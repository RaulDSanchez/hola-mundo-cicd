$ErrorActionPreference = "Stop"
$envFile = Join-Path $PSScriptRoot ".env.local"
if (-not (Test-Path $envFile)) { throw "No existe .env.local. Copia .env.example y completa los valores." }

Get-Content $envFile | Where-Object { $_ -match '^\s*[^#\s].*=' } | ForEach-Object {
    $k, $v = $_ -split '=', 2
    Set-Item -Path "Env:$($k.Trim())" -Value $v.Trim().Trim('"')
}

if (-not $env:DOCKERHUB_USERNAME -or -not $env:DOCKERHUB_TOKEN -or $env:DOCKERHUB_TOKEN -eq "PEGA_AQUI_UN_TOKEN_NUEVO") {
    throw "Completa DOCKERHUB_USERNAME y DOCKERHUB_TOKEN en .env.local"
}

gh secret set DOCKERHUB_USERNAME --body $env:DOCKERHUB_USERNAME
if ($LASTEXITCODE -ne 0) { throw "No se pudo configurar DOCKERHUB_USERNAME en GitHub." }
gh secret set DOCKERHUB_TOKEN --body $env:DOCKERHUB_TOKEN
if ($LASTEXITCODE -ne 0) { throw "No se pudo configurar DOCKERHUB_TOKEN en GitHub." }
if ($env:RENDER_DEPLOY_HOOK) {
    gh secret set RENDER_DEPLOY_HOOK --body $env:RENDER_DEPLOY_HOOK
    if ($LASTEXITCODE -ne 0) { throw "No se pudo configurar RENDER_DEPLOY_HOOK en GitHub." }
}
Write-Host "Secrets cargados."
