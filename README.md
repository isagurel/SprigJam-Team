# SprigJam — Ekip Projesi

Unity **2022.3.62f3** | 2D jam projesi

## Hızlı başlangıç (ekip)

### 1. Repoyu klonla

```bash
git clone git@github.com:isagurel/SprigJam-Team.git
cd SprigJam-Team
```

HTTPS:

```bash
git clone https://github.com/isagurel/SprigJam-Team.git
```

### 2. Unity ile aç

1. [Unity Hub](https://unity.com/download) kurulu olsun.
2. **Installs** → Editor **2022.3.62f3** kur (yoksa).
3. **Projects → Open** → klonladığın `SprigJam-Team` klasörü.
4. İlk açılışta paket import’u bitene kadar bekle.

### 3. Çalış ve gönder

```bash
git checkout -b feature/senin-ozelligin
# Unity + kod...
git add .
git commit -m "Ne yaptığını yaz"
git push -u origin feature/senin-ozelligin
```

GitHub’da **Pull Request** aç → merge.

Güncel kalmak için:

```bash
git checkout main
git pull
```

## Repo sahibi: ekip üyesi ekleme

GitHub → **Settings → Collaborators → Add people** → arkadaşların kullanıcı adı → **Write**.

## Kurallar

- Unity sürümü: **2022.3.62f3** (başka sürüm açmayın).
- `Library/`, `Temp/`, `Logs/`, `UserSettings/` commit edilmez.
- Büyük binary’ler için gerekirse Git LFS kullanın.
- Ana dal: `main`. Günlük iş: feature branch + PR.

## Klasör yapısı

- `Assets/Scenes/` — sahneler
- `Assets/Scripts/` — C# kodları
- `ProjectSettings/` — Unity ayarları (dikkatli merge)

## Sorun giderme

| Sorun | Çözüm |
|--------|--------|
| Clone olmuyor | Collaborator davetini kabul et veya repo public mi kontrol et |
| Yanlış Unity sürümü | Hub’dan 2022.3.62f3 kur |
| Merge conflict | Unity YAML dosyalarında dikkatli ol; gerekirse sahneyi yeniden kaydet |
