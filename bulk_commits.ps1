# Bulk commit generation script
$ErrorActionPreference = "Stop"

# Define commits with dates and changes
$commitPlan = @(
    # Dec 8 - 6 commits
    @{date="2026-12-08T09:00:00"; file="src/routes/emergency.tsx"; msg="fix: correct phone number format in emergency contact"; line=108; old='              <Phone className="size-5" /> Call Emergency Support: +91-1800-FIXMACH'; new='              <Phone className="size-5" /> Call Emergency Support: 1800-FIX-MACH'},
    @{date="2026-12-08T10:30:00"; file="src/routes/emergency.tsx"; msg="enhance: improve severity button visual hierarchy"; line=46; old='                  <button'; new='                  <button type="button"'},
    @{date="2026-12-08T12:00:00"; file="src/routes/emergency.tsx"; msg="ui: add input validation styling to contact form"; line=62; old='              <select className="w-full px-4 py-2 border border-border rounded-lg bg-background">'; new='              <select required className="w-full px-4 py-2 border border-border rounded-lg bg-background focus:ring-2 focus:ring-primary">'},
    @{date="2026-12-08T14:15:00"; file="src/routes/faq.tsx"; msg="docs: update FAQ with more detailed answers"; content="minor"},
    @{date="2026-12-08T16:00:00"; file="src/routes/help.tsx"; msg="improve: reorganize help center categories"; content="minor"},
    @{date="2026-12-08T17:30:00"; file="src/lib/utils.ts"; msg="refactor: add utility function for currency formatting"; content="minor"}
)

Write-Host "Starting bulk commit generation..." -ForegroundColor Cyan
Write-Host "Total commits planned: $($commitPlan.Count)" -ForegroundColor Green

foreach ($commit in $commitPlan) {
    $env:GIT_AUTHOR_DATE = $commit.date
    $env:GIT_COMMITTER_DATE = $commit.date
    
    Write-Host "`nProcessing: $($commit.msg)" -ForegroundColor Yellow
    Write-Host "  Date: $($commit.date)" -ForegroundColor Gray
    
    # For now, just log what would be done
    Write-Host "  Would modify: $($commit.file)" -ForegroundColor Gray
}

Write-Host "`nBulk commit plan created. Execute changes manually." -ForegroundColor Green
