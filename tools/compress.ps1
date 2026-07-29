param([Parameter(Mandatory)][string]$Ffmpeg)
$ErrorActionPreference = 'Stop'
$root = 'C:\landing-page-vt'
$map = @(
  @{ in = "$root\originals\Motion\Draxz mior.mp4";                        out = 'm-draxz' },
  @{ in = "$root\originals\Motion\Introdução 2.mp4";                      out = 'm-introducao-2' },
  @{ in = "$root\originals\Motion\Part 1 motion.mp4";                     out = 'm-part-1' },
  @{ in = "$root\originals\Motion\Kira verso 1.mp4";                      out = 'm-kira' },
  @{ in = "$root\originals\Motion\Refrão Maki.mp4";                       out = 'm-refrao-maki' },
  @{ in = "$root\originals\Motion\Biolink(1).mp4";                        out = 'm-biolink' },
  @{ in = "$root\originals\Motion\hakari.mp4";                            out = 'm-hakari' },
  @{ in = "$root\originals\Motion\Portfólio.mp4";                         out = 'm-portfolio' },
  @{ in = "$root\originals\Motion\Portfólio_1.mp4";                       out = 'm-portfolio-1' },
  @{ in = "$root\originals\Vídeos comuns\=São joão.mp4";                   out = 'c-sao-joao' },
  @{ in = "$root\originals\Vídeos comuns\Bruna miraj v6.mp4";              out = 'c-bruna-miraj' },
  @{ in = "$root\originals\Vídeos comuns\Kali .mov";                       out = 'c-kali' },
  @{ in = "$root\originals\Vídeos comuns\Rodrigo vídeo 01 finalizado.mp4"; out = 'c-rodrigo' },
  @{ in = "$root\originals\Vídeos comuns\Rutra 3.mp4";                     out = 'c-rutra-3' },
  @{ in = "$root\originals\Vídeos comuns\Bruna Deus mimimi.mp4";           out = 'c-bruna-deus' },
  @{ in = "$root\originals\Vídeos comuns\Kali competição de lacre.mp4";    out = 'c-kali-lacre' },
  @{ in = "$root\originals\Vídeos comuns\Rutra 4.mp4";                     out = 'c-rutra-4' },
  @{ in = "$root\originals\Vídeos comuns\Kátia processo alteração.mp4";    out = 'c-katia' },
  @{ in = "$root\originals\Vídeos comuns\Bruna Ryoriii.mp4";               out = 'c-bruna-ryoriii' },
  @{ in = "$root\originals\Vídeos comuns\Drink com sua advogada.mp4";      out = 'c-drink' },
  @{ in = "$root\originals\Vídeos comuns\Boxeee.mp4";                      out = 'c-boxe' }
)
New-Item -ItemType Directory -Force "$root\site\videos", "$root\site\posters" | Out-Null
# menor lado <=720, nunca aumenta, dimensões pares
$scale720 = "scale=ceil(iw*min(1\,720/min(iw\,ih))/2)*2:ceil(ih*min(1\,720/min(iw\,ih))/2)*2"
$scale540 = "scale=ceil(iw*min(1\,540/min(iw\,ih))/2)*2:ceil(ih*min(1\,540/min(iw\,ih))/2)*2"
foreach ($m in $map) {
  $dst = "$root\site\videos\$($m.out).mp4"
  if (-not (Test-Path $dst)) {
    & $Ffmpeg -y -hide_banner -loglevel error -i $m.in -vf $scale720 -c:v libx264 -crf 28 -preset medium -pix_fmt yuv420p -c:a aac -b:a 96k -movflags +faststart $dst
    if ($LASTEXITCODE -ne 0) { throw "ffmpeg falhou: $($m.in)" }
  }
  & $Ffmpeg -y -hide_banner -loglevel error -ss 1 -i $dst -frames:v 1 -q:v 4 "$root\site\posters\$($m.out).jpg"
  if ($LASTEXITCODE -ne 0) { throw "poster falhou: $($m.out)" }
  Write-Output "OK $($m.out)"
}
# hero: hakari sem áudio, 540p, crf 30
$heroDst = "$root\site\videos\hero.mp4"
if (-not (Test-Path $heroDst)) {
  & $Ffmpeg -y -hide_banner -loglevel error -i "$root\originals\Motion\hakari.mp4" -vf $scale540 -an -c:v libx264 -crf 30 -preset medium -pix_fmt yuv420p -movflags +faststart $heroDst
  if ($LASTEXITCODE -ne 0) { throw "ffmpeg falhou: hero" }
}
& $Ffmpeg -y -hide_banner -loglevel error -ss 1 -i $heroDst -frames:v 1 -q:v 4 "$root\site\posters\hero.jpg"
Write-Output "OK hero"
