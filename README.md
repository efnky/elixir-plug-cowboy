# elixir-plug-cowboy 🔴

Bölüm 1 — Framework / proje tipi. **Saf mix (Dockerfile YOK).**

Plug/Cowboy tabanlı generic HTTP servis (**Phoenix yok**). `mix.exs`'te "phoenix" geçmediği
için komuta `Framework="Elixir"` tespit eder (Phoenix'ten ayırmaz). 🔴 Port dile-özel regex
olmadığından AI fallback'e düşer — Phoenix olmayan generic HTTP'de doğru portu (4000)
bulabilecek mi, doğrula. Build başarılı olursa port davranışı ölçülür.

- Dil/Framework: Elixir 1.20 / Plug + Cowboy (plug_cowboy ~> 2.7), Phoenix yok
- Bağımlılık: plug_cowboy (Cowboy HTTP)
- Mimari: Monolit
- Build path: Dockerfile yok — komuta davranışı gözlemlenecek
- Port: 4000 (`PORT` env okur, 0.0.0.0)
- Dockerfile: yok
