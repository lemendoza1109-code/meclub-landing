# ── Subir MeClub a GitHub ──────────────────────────────────────────────
# Ejecuta este script desde la carpeta del proyecto

$projectPath = "c:\Users\lemen\OneDrive\Documentos\Proyectos Antigravity\MeClub"
Set-Location $projectPath

Write-Host "📁 Inicializando repositorio git..." -ForegroundColor Cyan

# Crear .gitignore para excluir archivos innecesarios
@"
.agents/
*.ps1
*.bat
"@ | Out-File -FilePath ".gitignore" -Encoding UTF8

# Inicializar git
git init
git remote add origin https://github.com/lemendoza1109-code/meclub-landing.git 2>$null

Write-Host "➕ Agregando todos los archivos..." -ForegroundColor Cyan
git add .

Write-Host "💾 Creando commit inicial..." -ForegroundColor Cyan
git commit -m "🚀 MeClub landing page — versión inicial completa"

Write-Host "⬆️  Subiendo a GitHub..." -ForegroundColor Cyan
git branch -M main
git push -u origin main --force

Write-Host "✅ ¡Listo! Proyecto subido a GitHub." -ForegroundColor Green
Write-Host "🔗 URL: https://github.com/lemendoza1109-code/meclub-landing" -ForegroundColor Yellow
