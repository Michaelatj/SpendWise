# Beban bergelombang untuk demo HPA: naik, turun, naik lagi.
$phases = @(
  @("Baseline (sepi)",           0,  60),
  @("Naik bertahap",             2,  60),
  @("Ramai",                     6,  90),
  @("PUNCAK (jam sibuk)",       10, 120),
  @("Turun",                     3,  90),
  @("Sepi",                      0, 120),
  @("Gelombang kedua (singkat)", 8,  90),
  @("Sepi kembali",              0, 120)
)
kubectl apply -f k8s/loadtest/loadtest.yaml | Out-Null
foreach ($p in $phases) {
  $name = $p[0]; $users = $p[1]; $secs = $p[2]
  kubectl -n spendwise scale deployment/load-generator --replicas=$users | Out-Null
  Write-Host ("[{0}] {1}: {2} pengguna virtual selama {3} detik" -f (Get-Date -Format "HH:mm:ss"), $name, $users, $secs)
  Start-Sleep -Seconds $secs
}
kubectl delete -f k8s/loadtest/loadtest.yaml | Out-Null
Write-Host "Selesai. Pantau HPA sampai replika kembali ke 2."
