#!/usr/bin/env pwsh
# Claude Code statusline - Windows (PowerShell 5.1+)

$input_text = $input | Out-String
try { $data = $input_text | ConvertFrom-Json } catch { $data = $null }

$user      = $env:USERNAME
$host_name = $env:COMPUTERNAME.ToLower() -replace '-.*', ''

$dir = $null
if ($data -and $data.workspace -and $data.workspace.current_dir) { $dir = $data.workspace.current_dir }
elseif ($data -and $data.cwd) { $dir = $data.cwd }
if (-not $dir) { $dir = (Get-Location).Path }
$dir_display = $dir -replace [regex]::Escape($env:USERPROFILE), '~'

$model = $null
if ($data -and $data.model -and $data.model.display_name) { $model = $data.model.display_name }

$used = $null
if ($data -and $data.context_window -and ($null -ne $data.context_window.used_percentage)) {
    $used = $data.context_window.used_percentage
}

$RESET  = "`e[0m"
$BOLD   = "`e[1m"
$DIM    = "`e[2m"
$GRAY   = "`e[90m"
$PURPLE = "`e[35m"
$CYAN   = "`e[96m"
$YELLOW = "`e[93m"
$GREEN  = "`e[92m"
$RED    = "`e[91m"

# Unicode chars via code points (avoids encoding issues)
$diamond = [char]0x25C6  # ◆
$arrow   = [char]0x203A  # ›
$pipe    = [char]0x2502  # │
$star    = [char]0x2726  # ✦
$filled  = [char]0x25B0  # ▰
$empty_c = [char]0x25B1  # ▱

$sep  = "${GRAY} $arrow ${RESET}"
$left = "${GRAY}$diamond${RESET} ${BOLD}${PURPLE}${user}@${host_name}${RESET}${sep}${BOLD}${CYAN}${dir_display}${RESET}"

$right = ""
if ($model) {
    $right = "${YELLOW}$star ${model}${RESET}"
}

if ($null -ne $used) {
    $used_int = [int][math]::Round($used)
    if ($used_int -ge 80)     { $ctx_color = $RED }
    elseif ($used_int -ge 50) { $ctx_color = $YELLOW }
    else                      { $ctx_color = $GREEN }

    $bar_width  = 10
    $fill_count = [int]($used_int * $bar_width / 100)
    $empty_count = $bar_width - $fill_count
    $bar = ($filled.ToString() * $fill_count) + ($empty_c.ToString() * $empty_count)

    $right = "${right}  ${GRAY}$pipe${RESET}  ${ctx_color}${bar}${RESET}  ${DIM}${used_int}%${RESET}"
}

if ($right) {
    [Console]::Write("${left}  ${GRAY}$pipe${RESET}  ${right}")
} else {
    [Console]::Write($left)
}
