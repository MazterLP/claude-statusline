#!/usr/bin/env pwsh
# Claude Code statusline — Windows (PowerShell 7+)

$input_text = $input | Out-String
try { $data = $input_text | ConvertFrom-Json } catch { $data = $null }

$user      = $env:USERNAME
$host_name = $env:COMPUTERNAME.ToLower() -replace '-.*', ''
$dir       = $data?.workspace?.current_dir ?? $data?.cwd ?? (Get-Location).Path
$dir_display = $dir -replace [regex]::Escape($env:USERPROFILE), '~'

$model = $data?.model?.display_name
$used  = $data?.context_window?.used_percentage

$RESET  = "`e[0m"
$BOLD   = "`e[1m"
$DIM    = "`e[2m"
$GRAY   = "`e[90m"
$PURPLE = "`e[35m"
$CYAN   = "`e[96m"
$YELLOW = "`e[93m"
$GREEN  = "`e[92m"
$RED    = "`e[91m"

$sep  = "${GRAY} › ${RESET}"
$left = "${GRAY}◆${RESET} ${BOLD}${PURPLE}${user}@${host_name}${RESET}${sep}${BOLD}${CYAN}${dir_display}${RESET}"

$right = ""
if ($model) {
    $right = "${YELLOW}✦ ${model}${RESET}"
}

if ($null -ne $used) {
    $used_int = [int][math]::Round($used)
    if ($used_int -ge 80)      { $ctx_color = $RED }
    elseif ($used_int -ge 50)  { $ctx_color = $YELLOW }
    else                       { $ctx_color = $GREEN }

    $bar_width = 10
    $filled    = [int]($used_int * $bar_width / 100)
    $empty     = $bar_width - $filled
    $bar       = ('▰' * $filled) + ('▱' * $empty)

    $right = "${right}  ${GRAY}│${RESET}  ${ctx_color}${bar}${RESET}  ${DIM}${used_int}%${RESET}"
}

if ($right) {
    [Console]::Write("${left}  ${GRAY}│${RESET}  ${right}")
} else {
    [Console]::Write($left)
}
