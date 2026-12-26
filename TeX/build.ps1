param(
    [ValidateSet("all", "short", "novella", "long")]
    [string]$Template = "all",
    [switch]$Clean
)

$ErrorActionPreference = "Stop"
$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path

$targets = if ($Template -eq "all") {
    @("short", "novella", "long")
} else {
    @($Template)
}

$passesMap = @{
    "short"   = 2
    "novella" = 2
    "long"    = 2
}

$exts = @("aux", "log", "out", "toc", "lof", "lot", "xdv", "fls", "fdb_latexmk", "synctex.gz")

foreach ($name in $targets) {
    $dir = Join-Path $scriptDir $name
    if (-not (Test-Path $dir)) {
        throw "找不到模板目录: $dir"
    }

    Push-Location $dir
    try {
        if ($Clean) {
            foreach ($ext in $exts) {
                $path = Join-Path $dir "main.$ext"
                if (Test-Path $path) {
                    Remove-Item $path -Force
                }
            }
            Write-Host "[$name] 已清理辅助文件。" -ForegroundColor Green
            continue
        }

        $passes = $passesMap[$name]
        for ($i = 1; $i -le $passes; $i++) {
            Write-Host "[$name] 第 $i/$passes 次 xelatex 编译..." -ForegroundColor Cyan
            & xelatex -interaction=nonstopmode -halt-on-error main.tex | Out-Null
            if ($LASTEXITCODE -ne 0) {
                throw "[$name] 第 $i 次编译失败，请查看 $dir\main.log"
            }
        }
        Write-Host "[$name] 编译完成: $(Join-Path $dir 'main.pdf')" -ForegroundColor Green
    }
    finally {
        Pop-Location
    }
}
