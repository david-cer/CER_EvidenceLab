param(
    [Parameter(Mandatory = $true)]
    [string]$StagedRepository,
    [Parameter(Mandatory = $true)]
    [string]$ReviewDirectory
)

$ErrorActionPreference = 'Stop'
$staged = (Resolve-Path -LiteralPath $StagedRepository).Path
$review = $ExecutionContext.SessionState.Path.GetUnresolvedProviderPathFromPSPath($ReviewDirectory)
if (Test-Path -LiteralPath $review) { throw 'Choose a new directory for the review clone.' }

$stagedOptions = @('-C', $staged, '-c', ('safe.directory=' + $staged.Replace('\', '/')))
$cloneUrl = git @stagedOptions remote get-url origin
if ($LASTEXITCODE -ne 0) { throw 'The staged repository needs a Forgejo origin.' }
$pushUrl = git @stagedOptions remote get-url --push origin
if ($LASTEXITCODE -ne 0) { throw 'Could not read the Forgejo push URL.' }
$forgejo = $null
if ($cloneUrl -cne $pushUrl -or
    ![Uri]::TryCreate($cloneUrl, [UriKind]::Absolute, [ref]$forgejo) -or
    !$forgejo.IsLoopback -or $forgejo.Scheme -notin 'http', 'https' -or
    $forgejo.UserInfo -or $forgejo.Query -or $forgejo.Fragment) {
    throw 'Use the same local Forgejo repository URL for clone and push, with no credentials in the URL.'
}

$branch = 'codex/claude-evidence-demo'
$ref = "refs/heads/$branch"
git @stagedOptions cat-file -e "$($ref):claude-pilot/export/manifest.json"
if ($LASTEXITCODE -ne 0) { throw 'The staged demo branch needs a sealed Claude pilot export.' }

$username = $env:EVIDENCELAB_FORGEJO_USER
$pat = $env:EVIDENCELAB_FORGEJO_PAT
if ($env:OS -eq 'Windows_NT') {
    if (!$username) { $username = [Environment]::GetEnvironmentVariable('EVIDENCELAB_FORGEJO_USER', 'User') }
    if (!$pat) { $pat = [Environment]::GetEnvironmentVariable('EVIDENCELAB_FORGEJO_PAT', 'User') }
}
if (!$username -or !$pat) { throw 'Set EVIDENCELAB_FORGEJO_USER and EVIDENCELAB_FORGEJO_PAT before publishing.' }

$previousHeader = $env:EVIDENCELAB_FORGEJO_AUTH_HEADER
try {
    $basic = [Text.Encoding]::UTF8.GetBytes("$($username):$pat")
    $env:EVIDENCELAB_FORGEJO_AUTH_HEADER = 'Authorization: Basic ' + [Convert]::ToBase64String($basic)
    $gitOptions = @(
        '--config-env=http.' + $forgejo.AbsoluteUri + '.extraHeader=EVIDENCELAB_FORGEJO_AUTH_HEADER'
        '-c', 'credential.interactive=false'
        '-c', 'http.followRedirects=false'
    )

    git @gitOptions @stagedOptions push origin "$($ref):$ref"
    if ($LASTEXITCODE -ne 0) { throw 'Forgejo rejected the push. Check that the token can write to the repository.' }
    git @gitOptions clone --single-branch --branch $branch $cloneUrl $review
    if ($LASTEXITCODE -ne 0) { throw 'Forgejo could not create the review clone.' }
    Write-Host "Choose the export folder at $(Join-Path $review 'claude-pilot/export')"
} finally {
    $env:EVIDENCELAB_FORGEJO_AUTH_HEADER = $previousHeader
}
