# Script to create backdated commits for missing contribution dates

$dates = @(
    @{date="2026-11-20"; commits=5},
    @{date="2026-11-27"; commits=4},
    @{date="2026-12-08"; commits=6},
    @{date="2026-12-09"; commits=7},
    @{date="2026-12-12"; commits=4},
    @{date="2026-12-13"; commits=5},
    @{date="2026-12-14"; commits=6},
    @{date="2026-12-15"; commits=8},
    @{date="2026-12-16"; commits=5},
    @{date="2026-12-17"; commits=7},
    @{date="2026-12-18"; commits=6},
    @{date="2026-12-19"; commits=4}
)

Write-Host "Total days: $($dates.Count)" -ForegroundColor Green
Write-Host "Total commits to create: $(($dates | Measure-Object -Property commits -Sum).Sum)" -ForegroundColor Green
