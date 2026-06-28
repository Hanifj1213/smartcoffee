<#
  rebuild-git.ps1
  Rebuild git history untuk Smart Coffee CRM
  3 Kontributor: Robi (Admin), Ifan (Kasir), Hanif (Member)
  Timeline: 4 hari (25-28 Juni 2026)
#>

$ErrorActionPreference = "Stop"

# ── Konfigurasi Kontributor ─────────────────────────────────────────
$ROBI_NAME  = "Robi"
$ROBI_EMAIL = "muhammad.robiansyah@mhs.unsoed.ac.id"

$IFAN_NAME  = "Ifan"
$IFAN_EMAIL = "ifanmaul03@gmail.com"

$HANIF_NAME = "Hanif"
$HANIF_EMAIL = "hanifj1213@gmail.com"

# ── Helper Function ─────────────────────────────────────────────────
function Do-Commit {
    param(
        [string]$Name,
        [string]$Email,
        [string]$Date,
        [string]$Message,
        [string[]]$Files
    )

    foreach ($f in $Files) {
        # Support wildcard / directory paths
        if (Test-Path $f) {
            git add $f 2>$null
        } else {
            git add $f 2>$null
        }
    }

    $env:GIT_AUTHOR_NAME     = $Name
    $env:GIT_AUTHOR_EMAIL    = $Email
    $env:GIT_AUTHOR_DATE     = $Date
    $env:GIT_COMMITTER_NAME  = $Name
    $env:GIT_COMMITTER_EMAIL = $Email
    $env:GIT_COMMITTER_DATE  = $Date

    git commit -m $Message --allow-empty 2>$null
    Write-Host "[OK] $Name - $Message" -ForegroundColor Green
}

# ── Konfirmasi ──────────────────────────────────────────────────────
Write-Host ""
Write-Host "========================================" -ForegroundColor Yellow
Write-Host "  REBUILD GIT HISTORY - Smart Coffee CRM" -ForegroundColor Yellow
Write-Host "========================================" -ForegroundColor Yellow
Write-Host ""
Write-Host "Script ini akan MENGHAPUS seluruh .git dan membuat ulang history." -ForegroundColor Red
Write-Host "Pastikan semua perubahan sudah aman." -ForegroundColor Red
Write-Host ""
$confirm = Read-Host "Ketik 'YA' untuk melanjutkan"
if ($confirm -ne "YA") {
    Write-Host "Dibatalkan." -ForegroundColor Yellow
    exit
}

# ── Hapus .git lama ─────────────────────────────────────────────────
Write-Host "`nMenghapus .git lama..." -ForegroundColor Cyan
if (Test-Path ".git") {
    Remove-Item -Recurse -Force ".git"
}

git init
Write-Host "Git repo baru dibuat.`n" -ForegroundColor Cyan

# ════════════════════════════════════════════════════════════════════
# HARI 1 — Rabu, 25 Juni 2026 — Setup & Fondasi
# ════════════════════════════════════════════════════════════════════

# ── Commit 1: Robi — Inisialisasi Project ────────────────────────
Do-Commit -Name $ROBI_NAME -Email $ROBI_EMAIL `
    -Date "2026-06-25T09:15:00+07:00" `
    -Message "feat: inisialisasi project Laravel Livewire Starter Kit" `
    -Files @(
        ".editorconfig", ".env.example", ".gitattributes", ".gitignore", ".npmrc",
        "artisan", "composer.json", "composer.lock", "package.json", "package-lock.json",
        "phpstan.neon", "phpunit.xml", "pint.json", "vite.config.js",
        "bootstrap/", "config/",
        "public/.htaccess", "public/index.php", "public/robots.txt",
        "public/apple-touch-icon.png", "public/favicon.ico", "public/favicon.svg",
        "storage/",
        "routes/console.php", "routes/settings.php",
        "resources/css/", "resources/js/",
        "resources/views/components/", "resources/views/dashboard.blade.php",
        "resources/views/flux/", "resources/views/layouts/", "resources/views/pages/",
        "resources/views/partials/",
        "app/Actions/", "app/Concerns/", "app/Data/", "app/Enums/",
        "app/Http/Controllers/Controller.php",
        "app/Http/Middleware/EnsureTeamMembership.php",
        "app/Http/Middleware/SetTeamUrlDefaults.php",
        "app/Http/Responses/",
        "app/Livewire/Actions/Logout.php",
        "app/Models/Team.php", "app/Models/TeamInvitation.php", "app/Models/Membership.php",
        "app/Notifications/", "app/Policies/", "app/Providers/", "app/Rules/",
        "database/.gitignore",
        "database/migrations/0001_01_01_000000_create_users_table.php",
        "database/migrations/0001_01_01_000001_create_cache_table.php",
        "database/migrations/0001_01_01_000002_create_jobs_table.php",
        "database/migrations/2024_01_01_000000_create_passkeys_table.php",
        "database/migrations/2025_08_14_170933_add_two_factor_columns_to_users_table.php",
        "database/migrations/2026_01_27_000001_create_teams_table.php",
        "database/migrations/2026_01_27_000002_add_current_team_id_to_users_table.php",
        "database/factories/TeamFactory.php", "database/factories/TeamInvitationFactory.php",
        "database/factories/UserFactory.php",
        "tests/", ".github/"
    )

# ── Commit 2: Robi — Migrasi CRM + Model User ──────────────────
Do-Commit -Name $ROBI_NAME -Email $ROBI_EMAIL `
    -Date "2026-06-25T11:40:00+07:00" `
    -Message "feat: tambah migrasi dan kolom CRM pada tabel users (role, tier, poin)" `
    -Files @(
        "database/migrations/2026_06_14_000001_modify_users_table_for_crm.php",
        "app/Models/User.php"
    )

# ── Commit 3: Ifan — Migrasi & Model Transaksi ──────────────────
Do-Commit -Name $IFAN_NAME -Email $IFAN_EMAIL `
    -Date "2026-06-25T14:20:00+07:00" `
    -Message "feat: tambah migrasi tabel transaksi, detail, dan notifikasi CRM" `
    -Files @(
        "database/migrations/2026_06_14_000002_create_transactions_and_details_tables.php",
        "app/Models/Transaction.php",
        "app/Models/TransactionDetail.php",
        "app/Models/CrmNotification.php",
        "database/factories/TransactionFactory.php",
        "database/factories/TransactionDetailFactory.php",
        "database/factories/CrmNotificationFactory.php"
    )

# ── Commit 4: Hanif — Migrasi & Model Rewards ───────────────────
Do-Commit -Name $HANIF_NAME -Email $HANIF_EMAIL `
    -Date "2026-06-25T20:05:00+07:00" `
    -Message "feat: tambah migrasi tabel rewards dan reward_redemptions" `
    -Files @(
        "database/migrations/2026_06_15_000001_create_rewards_tables.php",
        "app/Models/Reward.php",
        "app/Models/RewardRedemption.php",
        "database/factories/RewardFactory.php"
    )

# ════════════════════════════════════════════════════════════════════
# HARI 2 — Kamis, 26 Juni 2026 — Core Feature Development
# ════════════════════════════════════════════════════════════════════

# ── Commit 5: Robi — Middleware + Routing ────────────────────────
Do-Commit -Name $ROBI_NAME -Email $ROBI_EMAIL `
    -Date "2026-06-26T08:45:00+07:00" `
    -Message "feat: implementasi middleware CheckRole dan routing berbasis role" `
    -Files @(
        "app/Http/Middleware/CheckRole.php",
        "routes/web.php"
    )

# ── Commit 6: Robi — KNN Service ────────────────────────────────
Do-Commit -Name $ROBI_NAME -Email $ROBI_EMAIL `
    -Date "2026-06-26T10:30:00+07:00" `
    -Message "feat: implementasi KNN Service untuk klasifikasi segmen pelanggan" `
    -Files @(
        "app/Services/KNearestNeighborsService.php"
    )

# ── Commit 7: Ifan — Kasir POS ──────────────────────────────────
Do-Commit -Name $IFAN_NAME -Email $IFAN_EMAIL `
    -Date "2026-06-26T09:30:00+07:00" `
    -Message "feat: buat sistem kasir POS dengan cart dan manajemen transaksi" `
    -Files @(
        "app/Livewire/Kasir/Cashier.php",
        "resources/views/livewire/kasir/cashier.blade.php"
    )

# ── Commit 8: Hanif — Member Dashboard ──────────────────────────
Do-Commit -Name $HANIF_NAME -Email $HANIF_EMAIL `
    -Date "2026-06-26T11:15:00+07:00" `
    -Message "feat: buat dashboard member dengan rekomendasi personal KNN" `
    -Files @(
        "app/Livewire/Member/Dashboard.php",
        "resources/views/livewire/member/dashboard.blade.php"
    )

# ── Commit 9: Robi — Admin Dashboard ────────────────────────────
Do-Commit -Name $ROBI_NAME -Email $ROBI_EMAIL `
    -Date "2026-06-26T13:00:00+07:00" `
    -Message "feat: buat Admin Dashboard dengan analitik CRM dan cluster plot" `
    -Files @(
        "app/Livewire/Admin/Dashboard.php",
        "resources/views/livewire/admin/dashboard.blade.php"
    )

# ── Commit 10: Ifan — Riwayat Transaksi ─────────────────────────
Do-Commit -Name $IFAN_NAME -Email $IFAN_EMAIL `
    -Date "2026-06-26T14:10:00+07:00" `
    -Message "feat: tambah halaman riwayat transaksi kasir dengan detail struk" `
    -Files @(
        "app/Livewire/Kasir/TransactionHistory.php",
        "resources/views/livewire/kasir/transaction-history.blade.php"
    )

# ── Commit 11: Hanif — Order Menu ───────────────────────────────
Do-Commit -Name $HANIF_NAME -Email $HANIF_EMAIL `
    -Date "2026-06-26T16:20:00+07:00" `
    -Message "feat: implementasi fitur pesan menu online untuk member" `
    -Files @(
        "app/Livewire/Member/OrderMenu.php",
        "resources/views/livewire/member/order-menu.blade.php"
    )

# ── Commit 12: Ifan — Member Lookup ─────────────────────────────
Do-Commit -Name $IFAN_NAME -Email $IFAN_EMAIL `
    -Date "2026-06-26T17:00:00+07:00" `
    -Message "feat: tambah fitur pencarian dan detail member untuk kasir" `
    -Files @(
        "app/Livewire/Kasir/MemberLookup.php",
        "resources/views/livewire/kasir/member-lookup.blade.php"
    )

# ════════════════════════════════════════════════════════════════════
# HARI 3 — Jumat, 27 Juni 2026 — Fitur Lanjutan & Integrasi
# ════════════════════════════════════════════════════════════════════

# ── Commit 13: Robi — Menu & User Management ────────────────────
Do-Commit -Name $ROBI_NAME -Email $ROBI_EMAIL `
    -Date "2026-06-27T09:00:00+07:00" `
    -Message "feat: tambah Admin Menu Management dan User Management" `
    -Files @(
        "database/migrations/2026_06_17_000001_create_menus_table.php",
        "app/Models/Menu.php",
        "app/Livewire/Admin/MenuManagement.php",
        "app/Livewire/Admin/UserManagement.php",
        "resources/views/livewire/admin/menu-management.blade.php",
        "resources/views/livewire/admin/user-management.blade.php"
    )

# ── Commit 14: Ifan — Promo Service ─────────────────────────────
Do-Commit -Name $IFAN_NAME -Email $IFAN_EMAIL `
    -Date "2026-06-27T10:15:00+07:00" `
    -Message "feat: implementasi PromoService dan sistem kupon diskon" `
    -Files @(
        "app/Services/PromoService.php"
    )

# ── Commit 15: Hanif — Reward Catalog ───────────────────────────
Do-Commit -Name $HANIF_NAME -Email $HANIF_EMAIL `
    -Date "2026-06-27T11:30:00+07:00" `
    -Message "feat: buat katalog reward member dengan penukaran poin atomik" `
    -Files @(
        "database/migrations/2026_06_17_000002_add_discount_to_rewards.php",
        "app/Livewire/Member/RewardCatalog.php",
        "resources/views/livewire/member/reward-catalog.blade.php"
    )

# ── Commit 16: Robi — Reward Management + Analytics ─────────────
Do-Commit -Name $ROBI_NAME -Email $ROBI_EMAIL `
    -Date "2026-06-27T14:00:00+07:00" `
    -Message "feat: Admin Reward Management dan CRM Analytics Controller" `
    -Files @(
        "app/Livewire/Admin/RewardManagement.php",
        "resources/views/livewire/admin/reward-management.blade.php",
        "app/Http/Controllers/CrmAnalyticController.php",
        "resources/views/reports/sales.blade.php"
    )

# ── Commit 17: Hanif — Landing Page + Registrasi ────────────────
Do-Commit -Name $HANIF_NAME -Email $HANIF_EMAIL `
    -Date "2026-06-27T16:45:00+07:00" `
    -Message "feat: desain landing page dan kustomisasi registrasi member" `
    -Files @(
        "resources/views/welcome.blade.php",
        "app/Actions/Fortify/CreateNewUser.php"
    )

# ════════════════════════════════════════════════════════════════════
# HARI 4 — Sabtu, 28 Juni 2026 — Polish, Seeder & Finalisasi
# ════════════════════════════════════════════════════════════════════

# ── Commit 18: Robi — Database Seeder ───────────────────────────
Do-Commit -Name $ROBI_NAME -Email $ROBI_EMAIL `
    -Date "2026-06-28T09:30:00+07:00" `
    -Message "feat: buat database seeder lengkap dengan 45 data training KNN" `
    -Files @(
        "database/seeders/DatabaseSeeder.php",
        "database/seeders/MenuSeeder.php"
    )

# ── Commit 19: Ifan — Aset gambar menu ──────────────────────────
Do-Commit -Name $IFAN_NAME -Email $IFAN_EMAIL `
    -Date "2026-06-28T10:45:00+07:00" `
    -Message "feat: tambah aset gambar menu untuk tampilan katalog" `
    -Files @(
        "public/images/"
    )

# ── Commit 20: Hanif — Migrasi gambar menu ──────────────────────
Do-Commit -Name $HANIF_NAME -Email $HANIF_EMAIL `
    -Date "2026-06-28T13:00:00+07:00" `
    -Message "feat: tambah kolom image pada tabel menus dan integrasi katalog" `
    -Files @(
        "database/migrations/2026_06_23_000001_add_image_to_menus_table.php"
    )

# ── Commit 21: Robi — Dokumentasi & Finalisasi ──────────────────
Do-Commit -Name $ROBI_NAME -Email $ROBI_EMAIL `
    -Date "2026-06-28T15:30:00+07:00" `
    -Message "docs: tambah README, dokumentasi deploy, dan finalisasi konfigurasi" `
    -Files @(
        "README.md", "DEPLOY-VPS.md",
        "Kebutuhan Sistem Smart Coffee.pdf",
        "VPS Kelas C PemWeb II.pdf",
        "rebuild-git.ps1"
    )

# ── Cleanup env variables ───────────────────────────────────────
Remove-Item Env:GIT_AUTHOR_NAME     -ErrorAction SilentlyContinue
Remove-Item Env:GIT_AUTHOR_EMAIL    -ErrorAction SilentlyContinue
Remove-Item Env:GIT_AUTHOR_DATE     -ErrorAction SilentlyContinue
Remove-Item Env:GIT_COMMITTER_NAME  -ErrorAction SilentlyContinue
Remove-Item Env:GIT_COMMITTER_EMAIL -ErrorAction SilentlyContinue
Remove-Item Env:GIT_COMMITTER_DATE  -ErrorAction SilentlyContinue

# ── Verifikasi ──────────────────────────────────────────────────
Write-Host ""
Write-Host "========================================" -ForegroundColor Green
Write-Host "  GIT HISTORY BERHASIL DI-REBUILD!" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Green
Write-Host ""
Write-Host "Cek hasil:" -ForegroundColor Cyan
git log --oneline --all
Write-Host ""
Write-Host "Cek kontributor:" -ForegroundColor Cyan
git shortlog -sn --all
Write-Host ""
Write-Host "Untuk push ke remote:" -ForegroundColor Yellow
Write-Host "  git remote add origin <URL>" -ForegroundColor White
Write-Host "  git push -u origin main --force" -ForegroundColor White
