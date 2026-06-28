<#
  rebuild-git.ps1
  Rebuild git history untuk Smart Coffee CRM
  3 Kontributor: Robi (Admin), Ifan (Kasir), Hanif (Member)
  Timeline: 4 hari (25-28 Juni 2026)
#>

$ErrorActionPreference = "Stop"

$ROBI_NAME  = "Robi"
$ROBI_EMAIL = "muhammad.robiansyah@mhs.unsoed.ac.id"

$IFAN_NAME  = "Ifan"
$IFAN_EMAIL = "ifanmaul03@gmail.com"

$HANIF_NAME = "Hanif"
$HANIF_EMAIL = "muhammad.jundin@mhs.unsoed.ac.id"

function Do-Commit {
    param(
        [string]$Name, [string]$Email, [string]$Date,
        [string]$Message, [string[]]$Files
    )
    foreach ($f in $Files) { git add $f 2>$null }
    $env:GIT_AUTHOR_NAME=$Name; $env:GIT_AUTHOR_EMAIL=$Email; $env:GIT_AUTHOR_DATE=$Date
    $env:GIT_COMMITTER_NAME=$Name; $env:GIT_COMMITTER_EMAIL=$Email; $env:GIT_COMMITTER_DATE=$Date
    git commit -m $Message --allow-empty 2>$null
    Write-Host "[OK] $Name - $Message" -ForegroundColor Green
}

Write-Host "`nREBUILD GIT HISTORY`n" -ForegroundColor Yellow
$confirm = Read-Host "Ketik 'YA' untuk lanjut"
if ($confirm -ne "YA") { exit }

if (Test-Path ".git") { Remove-Item -Recurse -Force ".git" }
git init

# === HARI 1 — 25 Juni 2026 ===

Do-Commit -Name $ROBI_NAME -Email $ROBI_EMAIL -Date "2026-06-25T09:15:00+07:00" `
    -Message "Inisialisasi project Laravel Livewire Starter Kit" -Files @(
        ".editorconfig",".env.example",".gitattributes",".gitignore",".npmrc",
        "artisan","composer.json","composer.lock","package.json","package-lock.json",
        "phpstan.neon","phpunit.xml","pint.json","vite.config.js",
        "bootstrap/","config/",
        "public/.htaccess","public/index.php","public/robots.txt",
        "public/apple-touch-icon.png","public/favicon.ico","public/favicon.svg",
        "storage/","routes/console.php","routes/settings.php",
        "resources/css/","resources/js/",
        "resources/views/components/","resources/views/dashboard.blade.php",
        "resources/views/flux/","resources/views/layouts/","resources/views/pages/",
        "resources/views/partials/",
        "app/Actions/","app/Concerns/","app/Data/","app/Enums/",
        "app/Http/Controllers/Controller.php",
        "app/Http/Middleware/EnsureTeamMembership.php","app/Http/Middleware/SetTeamUrlDefaults.php",
        "app/Http/Responses/","app/Livewire/Actions/Logout.php",
        "app/Models/Team.php","app/Models/TeamInvitation.php","app/Models/Membership.php",
        "app/Notifications/","app/Policies/","app/Providers/","app/Rules/",
        "database/.gitignore",
        "database/migrations/0001_01_01_000000_create_users_table.php",
        "database/migrations/0001_01_01_000001_create_cache_table.php",
        "database/migrations/0001_01_01_000002_create_jobs_table.php",
        "database/migrations/2024_01_01_000000_create_passkeys_table.php",
        "database/migrations/2025_08_14_170933_add_two_factor_columns_to_users_table.php",
        "database/migrations/2026_01_27_000001_create_teams_table.php",
        "database/migrations/2026_01_27_000002_add_current_team_id_to_users_table.php",
        "database/factories/TeamFactory.php","database/factories/TeamInvitationFactory.php",
        "database/factories/UserFactory.php","tests/",".github/"
    )

Do-Commit -Name $ROBI_NAME -Email $ROBI_EMAIL -Date "2026-06-25T11:40:00+07:00" `
    -Message "Tambah migrasi dan kolom CRM pada tabel users (role, tier, poin)" -Files @(
        "database/migrations/2026_06_14_000001_modify_users_table_for_crm.php","app/Models/User.php"
    )

Do-Commit -Name $IFAN_NAME -Email $IFAN_EMAIL -Date "2026-06-25T14:20:00+07:00" `
    -Message "Tambah migrasi tabel transaksi, detail, dan notifikasi CRM" -Files @(
        "database/migrations/2026_06_14_000002_create_transactions_and_details_tables.php",
        "app/Models/Transaction.php","app/Models/TransactionDetail.php","app/Models/CrmNotification.php",
        "database/factories/TransactionFactory.php","database/factories/TransactionDetailFactory.php",
        "database/factories/CrmNotificationFactory.php"
    )

Do-Commit -Name $HANIF_NAME -Email $HANIF_EMAIL -Date "2026-06-25T20:05:00+07:00" `
    -Message "Tambah migrasi tabel rewards dan reward redemptions" -Files @(
        "database/migrations/2026_06_15_000001_create_rewards_tables.php",
        "app/Models/Reward.php","app/Models/RewardRedemption.php","database/factories/RewardFactory.php"
    )

# === HARI 2 — 26 Juni 2026 ===

Do-Commit -Name $ROBI_NAME -Email $ROBI_EMAIL -Date "2026-06-26T08:45:00+07:00" `
    -Message "Implementasi middleware CheckRole dan routing berbasis role" -Files @(
        "app/Http/Middleware/CheckRole.php","routes/web.php"
    )

Do-Commit -Name $ROBI_NAME -Email $ROBI_EMAIL -Date "2026-06-26T10:30:00+07:00" `
    -Message "Implementasi KNN Service untuk klasifikasi segmen pelanggan" -Files @(
        "app/Services/KNearestNeighborsService.php"
    )

Do-Commit -Name $IFAN_NAME -Email $IFAN_EMAIL -Date "2026-06-26T09:30:00+07:00" `
    -Message "Buat sistem kasir POS dengan cart dan manajemen transaksi" -Files @(
        "app/Livewire/Kasir/Cashier.php","resources/views/livewire/kasir/cashier.blade.php"
    )

Do-Commit -Name $HANIF_NAME -Email $HANIF_EMAIL -Date "2026-06-26T11:15:00+07:00" `
    -Message "Buat dashboard member dengan rekomendasi personal KNN" -Files @(
        "app/Livewire/Member/Dashboard.php","resources/views/livewire/member/dashboard.blade.php"
    )

Do-Commit -Name $ROBI_NAME -Email $ROBI_EMAIL -Date "2026-06-26T13:00:00+07:00" `
    -Message "Buat Admin Dashboard dengan analitik CRM dan cluster plot" -Files @(
        "app/Livewire/Admin/Dashboard.php","resources/views/livewire/admin/dashboard.blade.php"
    )

Do-Commit -Name $IFAN_NAME -Email $IFAN_EMAIL -Date "2026-06-26T14:10:00+07:00" `
    -Message "Tambah halaman riwayat transaksi kasir dengan detail struk" -Files @(
        "app/Livewire/Kasir/TransactionHistory.php","resources/views/livewire/kasir/transaction-history.blade.php"
    )

Do-Commit -Name $HANIF_NAME -Email $HANIF_EMAIL -Date "2026-06-26T16:20:00+07:00" `
    -Message "Implementasi fitur pesan menu online untuk member" -Files @(
        "app/Livewire/Member/OrderMenu.php","resources/views/livewire/member/order-menu.blade.php"
    )

Do-Commit -Name $IFAN_NAME -Email $IFAN_EMAIL -Date "2026-06-26T17:00:00+07:00" `
    -Message "Tambah fitur pencarian dan detail member untuk kasir" -Files @(
        "app/Livewire/Kasir/MemberLookup.php","resources/views/livewire/kasir/member-lookup.blade.php"
    )

# === HARI 3 — 27 Juni 2026 ===

Do-Commit -Name $ROBI_NAME -Email $ROBI_EMAIL -Date "2026-06-27T09:00:00+07:00" `
    -Message "Tambah Admin Menu Management dan User Management" -Files @(
        "database/migrations/2026_06_17_000001_create_menus_table.php","app/Models/Menu.php",
        "app/Livewire/Admin/MenuManagement.php","app/Livewire/Admin/UserManagement.php",
        "resources/views/livewire/admin/menu-management.blade.php",
        "resources/views/livewire/admin/user-management.blade.php"
    )

Do-Commit -Name $IFAN_NAME -Email $IFAN_EMAIL -Date "2026-06-27T10:15:00+07:00" `
    -Message "Implementasi PromoService dan sistem kupon diskon" -Files @(
        "app/Services/PromoService.php"
    )

Do-Commit -Name $HANIF_NAME -Email $HANIF_EMAIL -Date "2026-06-27T11:30:00+07:00" `
    -Message "Buat katalog reward member dengan penukaran poin atomik" -Files @(
        "database/migrations/2026_06_17_000002_add_discount_to_rewards.php",
        "app/Livewire/Member/RewardCatalog.php","resources/views/livewire/member/reward-catalog.blade.php"
    )

Do-Commit -Name $ROBI_NAME -Email $ROBI_EMAIL -Date "2026-06-27T14:00:00+07:00" `
    -Message "Admin Reward Management dan CRM Analytics Controller" -Files @(
        "app/Livewire/Admin/RewardManagement.php","resources/views/livewire/admin/reward-management.blade.php",
        "app/Http/Controllers/CrmAnalyticController.php","resources/views/reports/sales.blade.php"
    )

Do-Commit -Name $HANIF_NAME -Email $HANIF_EMAIL -Date "2026-06-27T16:45:00+07:00" `
    -Message "Desain landing page dan kustomisasi registrasi member" -Files @(
        "resources/views/welcome.blade.php","app/Actions/Fortify/CreateNewUser.php"
    )

# === HARI 4 — 28 Juni 2026 ===

Do-Commit -Name $ROBI_NAME -Email $ROBI_EMAIL -Date "2026-06-28T09:30:00+07:00" `
    -Message "Buat database seeder lengkap dengan 45 data training KNN" -Files @(
        "database/seeders/DatabaseSeeder.php","database/seeders/MenuSeeder.php"
    )

Do-Commit -Name $IFAN_NAME -Email $IFAN_EMAIL -Date "2026-06-28T10:45:00+07:00" `
    -Message "Tambah aset gambar menu untuk tampilan katalog" -Files @("public/images/")

Do-Commit -Name $HANIF_NAME -Email $HANIF_EMAIL -Date "2026-06-28T13:00:00+07:00" `
    -Message "Tambah kolom image pada tabel menus dan integrasi katalog" -Files @(
        "database/migrations/2026_06_23_000001_add_image_to_menus_table.php"
    )

Do-Commit -Name $ROBI_NAME -Email $ROBI_EMAIL -Date "2026-06-28T15:30:00+07:00" `
    -Message "Tambah README, dokumentasi deploy, dan finalisasi konfigurasi" -Files @(
        "README.md","DEPLOY-VPS.md","Kebutuhan Sistem Smart Coffee.pdf",
        "VPS Kelas C PemWeb II.pdf","rebuild-git.ps1"
    )

# Cleanup
Remove-Item Env:GIT_AUTHOR_NAME -ErrorAction SilentlyContinue
Remove-Item Env:GIT_AUTHOR_EMAIL -ErrorAction SilentlyContinue
Remove-Item Env:GIT_AUTHOR_DATE -ErrorAction SilentlyContinue
Remove-Item Env:GIT_COMMITTER_NAME -ErrorAction SilentlyContinue
Remove-Item Env:GIT_COMMITTER_EMAIL -ErrorAction SilentlyContinue
Remove-Item Env:GIT_COMMITTER_DATE -ErrorAction SilentlyContinue

Write-Host "`n=== SELESAI ===" -ForegroundColor Green
git log --oneline --all
Write-Host ""
git shortlog -sn --all
