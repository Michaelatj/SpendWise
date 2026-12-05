# Beban bergelombang untuk demo HPA: naik, turun, naik lagi.
$phases = @(
  @("Naik bertahap",             2,  30),
  @("Ramai",                     4,  30),
  @("PUNCAK (jam sibuk)",       6, 60),
  @("Turun",                     3,  30),
  @("Sepi",                      2, 30),
  @("Gelombang kedua (singkat)", 1,  30),
  @("Sepi kembali",              0, 30)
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
