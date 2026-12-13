# ============================================================================
#  Instala JetBrainsMono Nerd Font Mono en Windows (solo para tu usuario, sin admin)
#  Uso, desde PowerShell en Windows:
#     powershell -ExecutionPolicy Bypass -File .\install-font.ps1
#  Despues configura la fuente "JetBrainsMono Nerd Font Mono" en tu terminal
#  (ver la seccion "Fuente con iconos" del README).
# ============================================================================
$ErrorActionPreference = "Stop"

$tmp = Join-Path $env:TEMP ("nerdfont-" + [guid]::NewGuid())
New-Item -ItemType Directory -Force $tmp | Out-Null

Write-Host "==> Buscando la ultima version de Nerd Fonts..."
$rel = Invoke-RestMethod "https://api.github.com/repos/ryanoasis/nerd-fonts/releases/latest"
$asset = $rel.assets | Where-Object { $_.name -eq "JetBrainsMono.zip" }
Write-Host "    Version $($rel.tag_name) ($([math]::Round($asset.size / 1MB, 1)) MB)"

Write-Host "==> Descargando..."
& curl.exe -fsSL $asset.browser_download_url -o "$tmp\JetBrainsMono.zip"
Expand-Archive -Force "$tmp\JetBrainsMono.zip" "$tmp\x"

Write-Host "==> Instalando variantes Mono..."
$dst = "$env:LOCALAPPDATA\Microsoft\Windows\Fonts"
$reg = "HKCU:\Software\Microsoft\Windows NT\CurrentVersion\Fonts"
New-Item -ItemType Directory -Force $dst | Out-Null
if (-not (Test-Path $reg)) { New-Item -Path $reg -Force | Out-Null }

$n = 0
foreach ($f in Get-ChildItem "$tmp\x" -Filter "JetBrainsMonoNerdFontMono-*.ttf") {
    $target = Join-Path $dst $f.Name
    Copy-Item $f.FullName $target -Force
    $style = ($f.BaseName -replace '^JetBrainsMonoNerdFontMono-', '') -creplace '([a-z])([A-Z])', '$1 $2'
    New-ItemProperty -Path $reg -Name "JetBrainsMono Nerd Font Mono $style (TrueType)" `
        -Value $target -PropertyType String -Force | Out-Null
    $n++
}

# Avisa a las aplicaciones abiertas que hay fuentes nuevas
Add-Type -Namespace Win -Name Font -MemberDefinition `
    '[DllImport("user32.dll")] public static extern IntPtr SendMessageTimeout(IntPtr h,uint m,IntPtr w,IntPtr l,uint f,uint t,out IntPtr r);'
$r = [IntPtr]::Zero
[void][Win.Font]::SendMessageTimeout([IntPtr]0xffff, 0x1D, [IntPtr]::Zero, [IntPtr]::Zero, 2, 1000, [ref]$r)

Remove-Item -Recurse -Force $tmp
Write-Host "Listo: $n archivos instalados. Nombre de la fuente: 'JetBrainsMono Nerd Font Mono'"
Write-Host "Cierra y vuelve a abrir Windows Terminal / VS Code para que la detecten."
