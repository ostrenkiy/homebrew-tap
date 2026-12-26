# Installs Bycatch v0.8.0 on Windows and sets this computer up:
#
#   irm https://raw.githubusercontent.com/ostrenkiy/homebrew-tap/main/install.ps1 | iex
#
# It downloads one archive, checks it against the checksum below, copies the program to .local\bin in
# your user folder and runs `bycatch setup`, which says what it will change and asks two questions.
# A program that is here already on a computer that was never set up is only updated.
# To take everything out: bycatch setup --remove
# Written by `go run ./release` in the repository of Bycatch. Do not edit it here.
#
# It runs inside the window it was typed in, so it never says "exit", which would close that. The
# file is plain ASCII, because Windows PowerShell 5.1 reads it in the system's code page.
& {
    $ErrorActionPreference = 'Stop'
    $ProgressPreference = 'SilentlyContinue' # drawing it makes a download many times slower in 5.1
    $url = 'https://github.com/ostrenkiy/homebrew-tap/releases/download/v0.8.0/bycatch-v0.8.0-windows-amd64.zip'
    $sum = 'eb066e01435057683415c0cf5f23b09b8c22e3cac15dee7bffabaeec011037f0'
    $name = $url.Substring($url.LastIndexOf('/') + 1)

    $here = Get-Command bycatch -CommandType Application -ErrorAction SilentlyContinue | Select-Object -First 1
    if ($here -and $here.Source -like '*\scoop\*') {
        Write-Host 'Bycatch is here already, from Scoop. "scoop update bycatch" updates it.'
        & $here.Source setup --help *> $null
        if ($LASTEXITCODE -ne 0) { Write-Host 'It is too old for this: update it, then run "bycatch setup".' -ForegroundColor Yellow }
        else { & $here.Source setup @args }
        return
    }

    $work = Join-Path ([IO.Path]::GetTempPath()) "bycatch-$([Guid]::NewGuid())"
    New-Item -ItemType Directory -Path $work | Out-Null
    try {
        $zip = Join-Path $work $name
        try {
            [Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12
            (New-Object Net.WebClient).DownloadFile($url, $zip)
        }
        catch {
            Write-Host "Bycatch was not installed: the download did not work. Look at your connection and run the line again: $url" -ForegroundColor Red
            return
        }
        if ((Get-FileHash -LiteralPath $zip -Algorithm SHA256).Hash -ine $sum) {
            Write-Host 'Bycatch was not installed: the download is not the file that was published, so it was thrown away. Run the line again; if it stays so, tell us.' -ForegroundColor Red
            return
        }
        Expand-Archive -LiteralPath $zip -DestinationPath $work
        $install = Join-Path $work ($name -replace '\.zip$', '')
        $dir = Join-Path $env:USERPROFILE '.local\bin'
        if ($env:BYCATCH_INSTALL_DIR) { $dir = $env:BYCATCH_INSTALL_DIR }
        $had = Test-Path -LiteralPath (Join-Path $dir 'bycatch.exe')
        $env:BYCATCH_INSTALL_PART = '1'
        try {
            # A process of its own: its "exit" ends only that, and the policy counts only there.
            & powershell.exe -NoProfile -ExecutionPolicy Bypass -File (Join-Path $install 'install.ps1') -Dir $dir
            if ($LASTEXITCODE -ne 0) { return }
        }
        finally { Remove-Item Env:\BYCATCH_INSTALL_PART }
    }
    finally { Remove-Item -LiteralPath $work -Recurse -Force -ErrorAction SilentlyContinue }

    if (-not (($env:Path -split ';') -contains $dir)) { $env:Path = "$dir;$env:Path" }
    # An update writes no hooks for somebody who never ran the setup, such as a person who has only
    # repositories with files from `bycatch init`. Options say that a setup is wanted. The program says
    # whether it is so, asked outside of any repository. Without a clear answer the setup runs.
    if ($had -and $args.Count -eq 0) {
        Push-Location -LiteralPath ([IO.Path]::GetTempPath())
        try { $state = (& (Join-Path $dir 'bycatch.exe') check --json) -join '' }
        finally { Pop-Location }
        if ($state -like '*"part":"setup","code":"none"*') {
            Write-Host "This computer was never set up, so nothing else was changed. To set it up: bycatch setup"
            return
        }
    }
    & (Join-Path $dir 'bycatch.exe') setup @args
} @args
