# رفع ملفات الأداة فقط إلى السيرفر (بدون node_modules)
# المتطلبات: OpenSSH مثبت (scp / ssh) على ويندوز
#
# الاستخدام (مثال):
#   .\deploy-to-server.ps1 -RemoteHost "203.0.113.10"
#   .\deploy-to-server.ps1 -RemoteHost "your.domain.com" -RemoteUser "juhacar"
#
param(
  [Parameter(Mandatory = $true)]
  [string] $RemoteHost,
  [string] $RemoteUser = "juhacar",
  [string] $RemotePath = "/home/juhacar/be/tools/firebase-migrate"
)

$ErrorActionPreference = "Stop"
$ToolDir = $PSScriptRoot
$ProjectRoot = Split-Path (Split-Path $ToolDir -Parent) -Parent

$files = @(
  "migrate.mjs",
  "stream-upload-storage.mjs",
  "package.json",
  "package-lock.json"
)

$keySource = Join-Path $ProjectRoot "juha-456e1-firebase-adminsdk-fbsvc-5adefe2736.json"
if (-not (Test-Path -LiteralPath $keySource)) {
  Write-Error "لم يُعثر على مفتاح الخدمة المحلي: $keySource`nضع ملف JSON في جذر المشروع أو عدّل المسار داخل السكربت."
}

foreach ($name in $files) {
  $p = Join-Path $ToolDir $name
  if (-not (Test-Path -LiteralPath $p)) {
    Write-Error "ملف مفقود: $p"
  }
}

$target = "${RemoteUser}@${RemoteHost}:${RemotePath}/"
Write-Host "إنشاء المجلد على السيرفر إن لزم..."
ssh "${RemoteUser}@${RemoteHost}" "mkdir -p `"${RemotePath}`""

Write-Host "رفع ملفات الأداة..."
foreach ($name in $files) {
  $p = Join-Path $ToolDir $name
  scp $p "${RemoteUser}@${RemoteHost}:${RemotePath}/$name"
}

Write-Host "رفع مفتاح الخدمة باسم serviceAccount.json على السيرفر..."
scp $keySource "${RemoteUser}@${RemoteHost}:${RemotePath}/serviceAccount.json"

Write-Host "تم. على السيرفر نفّذ: cd $RemotePath && npm install"
